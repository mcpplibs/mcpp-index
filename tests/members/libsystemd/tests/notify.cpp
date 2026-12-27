#ifdef __linux__

#include <dlfcn.h>
#include <systemd/sd-daemon.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

#include <cstddef>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <string_view>

int main() {
    namespace fs = std::filesystem;
    const auto deployed = fs::read_symlink("/proc/self/exe").parent_path() / "lib/libsystemd.so.0";
    Dl_info library{};
    std::error_code error;
    if (dladdr(dlsym(RTLD_DEFAULT, "sd_notify"), &library) == 0 ||
        !fs::equivalent(library.dli_fname, deployed, error)) {
        std::fputs("Expected the packaged libsystemd.so.0\n", stderr);
        return 1;
    }

    const int receiver = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC | SOCK_NONBLOCK, 0);
    if (receiver < 0) return 2;

    sockaddr_un address{};
    address.sun_family = AF_UNIX;
    char notify_socket[sizeof(address.sun_path)]{};
    std::snprintf(notify_socket, sizeof(notify_socket), "@mcpp-libsystemd-%ld", static_cast<long>(getpid()));
    const auto name_size = std::strlen(notify_socket);
    std::memcpy(address.sun_path + 1, notify_socket + 1, name_size - 1);
    const auto address_size = static_cast<socklen_t>(offsetof(sockaddr_un, sun_path) + name_size);
    if (bind(receiver, reinterpret_cast<const sockaddr*>(&address), address_size) < 0 ||
        setenv("NOTIFY_SOCKET", notify_socket, 1) < 0) {
        close(receiver);
        return 3;
    }

    constexpr std::string_view expected{"READY=1\nSTATUS=mcpp consumer ready"};
    const int sent = sd_notify(1, expected.data());
    char message[128]{};
    const auto received = recv(receiver, message, sizeof(message), 0);
    close(receiver);
    if (sent <= 0 || received < 0 || std::string_view(message, received) != expected) {
        std::fputs("sd_notify did not deliver the expected status\n", stderr);
        return 4;
    }
    std::puts("Packaged libsystemd delivered READY and STATUS");
    return 0;
}

#else

int main() { return 0; }

#endif
