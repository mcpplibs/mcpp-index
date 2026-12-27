// Consumer test for compat.hiredis, offline: the public headers in both
// spellings are those of the asked version, and the library that is linked
// formats a command and parses a reply.
//
//   argv[1]  the expected hiredis version
#include <hiredis/hiredis.h>
#include <hiredis/async.h>

#include <adapters/poll.h>
#include <alloc.h>
#include <async.h>
#include <hiredis.h>
#include <read.h>
#include <sds.h>

#include <cstdio>
#include <cstring>
#include <string>

static int fail(const char* what) { std::printf("FAIL: %s\n", what); return 1; }

int main(int argc, char** argv) {
    const std::string header = std::to_string(HIREDIS_MAJOR) + "." + std::to_string(HIREDIS_MINOR) + "."
                               + std::to_string(HIREDIS_PATCH);
    std::printf("hiredis %s\n", header.c_str());
    if (argc > 1 && header != argv[1]) return fail("the headers are of another version");

    char* command = nullptr;
    const int length = redisFormatCommand(&command, "SET %s %s", "key", "value");
    if (length < 0) return fail("redisFormatCommand");
    const char expected[] = "*3\r\n$3\r\nSET\r\n$3\r\nkey\r\n$5\r\nvalue\r\n";
    const bool formatted = std::strcmp(command, expected) == 0;
    redisFreeCommand(command);
    if (!formatted) return fail("the formatted command");

    redisReader* reader = redisReaderCreate();
    void* reply = nullptr;
    if (!reader || redisReaderFeed(reader, "+PONG\r\n", 7) != REDIS_OK
        || redisReaderGetReply(reader, &reply) != REDIS_OK || !reply)
        return fail("redisReader");
    const auto* status = static_cast<redisReply*>(reply);
    const bool pong = status->type == REDIS_REPLY_STATUS && std::strcmp(status->str, "PONG") == 0;
    freeReplyObject(reply);
    redisReaderFree(reader);
    if (!pong) return fail("the parsed reply");

    std::printf("ok\n");
    return 0;
}
