# Changelog

维护说明：未发版的变更记录在 `## [Unreleased]` 下；准备发版时，按
`vX.Y.Z` 标题格式将累计条目整理到对应版本节，并按改动性质归入
`Added`、`Changed`、`Fixed`、`Docs` 或 `Chore`。每条记录只保留用户和维护者
需要知道的主线变化，不逐行复制提交差异。

## [Unreleased]

### Added

- **openkal-image 0.10.15：AArch64 上映像异常结束时，报告说得出完整的调用栈。** 建立在 openkal-linux 0.28.22 与 openkal-windows 0.24.18 之上：它们读调用栈时去掉返回地址的签名。运行器自身与格式都不变。CN 是标签的同一归档。
- **openlifa.opensal 0.8.7（及 `opensal-conformance`）：人的操作不必等上一幅画面；画面的内存随它的 `shown` 归还。** 两个可选的部分 `ahead` 与 `returns`，与 openhal 0.8.4 对显示的规定相同，用于程序的窗口。0.8.5 的 `pick`、`save`（人为程序选择文件）与 0.8.6 的 `gamepad` 一并进入索引。没有消息改变，不认识它们的程序照旧。CN 是标签的同一归档。openlifa/opensal#7、openlifa/opensal#8、openlifa/opensal#9。
- **openlifa.openhal 0.8.4（及 `openhal-conformance`）：人的操作不必等上一幅画面；画面的内存随它的 `shown` 归还。** 两个可选的部分：`ahead` 让用户在上一幅得到回答之前再画一幅，新的取代等着的；`returns` 让一个窗口只需一幅画面的内存。没有消息改变，不认识它们的程序照旧。CN 是标签的同一归档。openlifa/openhal#11。
- **openlifa.openhal 0.8.3（及 `openhal-conformance`）：电源是一类设备；程序说明它听哪些输入，窗口属于哪个程序。** 新增 `openhal.power`：计算机是否接着外部电源、是否在省电，以及每块电池的电量与状态，两部分分开授予。0.8.2 的 `listens` 与 `program` 一并进入索引：没有人听的手柄不打开，窗口以程序的名字归类。没有消息改变。CN 是标签的同一归档。openlifa/openhal#9、openlifa/openhal#10。
- **openkal-linux 0.28.22、openkal-windows 0.24.18：AArch64 上的崩溃报告和采样说得出完整的调用栈。** 映像给返回地址加签名（`pac-ret`），此前读调用栈时没有去掉，只有最里面的函数有名字。openkal-linux 同时让没有名字的内存可以由接收的一方封存。x86-64 上没有变化。CN 是各标签的同一归档。openkal-org/openkal-linux#29、openkal-org/openkal-windows#23。
- **openkal-image 0.10.14：映像可以问处理器允许它用哪些指令（`kal_task_instructions`）；启动只问需要的事实。** 快照的事实是初始化函数问过的那些，一次启动 0.62 ms 中少 0.035 ms。运行器保留帧指针，映像异常结束时 `KAL_REPORTS` 的报告能说出映像里的调用栈。已发布的映像照常运行，格式不变。CN 是标签的同一归档。openkal-org/openkal-image#33。
- **openkal-musl 0.32.7：64 位 ARM 上的程序知道可以用哪些指令。** `getauxval` 在每个系统上都按 Linux 的定义回答 `AT_HWCAP` 与 `AT_HWCAP2`（需要 openkal 0.27.13），按它选择算法的库不再走最慢的路：Apple M1 Pro 上映像的 SHA-256 从 199 MB/s 到 2,331 MB/s。在更早的实现或运行器上，回答与之前相同。CN 是标签的同一归档。openkal-org/openkal-musl#19。
- **openkal 0.27.13、openkal-linux 0.28.21、openkal-macos 0.25.14、openkal-windows 0.24.17：程序可以问处理器允许它用哪些指令；崩溃说得出位置。** openkal 新增可选的 `kal_task_instructions`（AArch64 的标识寄存器），映像据此使用 SHA-2 等指令。三个实现在环境变量 `KAL_REPORTS` 所指的目录里写下程序异常结束的原因、调用栈与内存用量，`abort` 与没有人接的异常也在内；没有设置时行为不变。出错地址紧挨栈指针时报告栈已用完。openkal-linux 同时修复：不能发送的最高信号会让 `kal_task_interrupt` 不成立（qemu-user）。CN 是各标签的同一归档。openkal-org/openkal#17、openkal-org/openkal-linux#28、openkal-org/openkal-macos#21、openkal-org/openkal-windows#22。
- **mcpp:platforms 0.3.0：OpenHarmony。** `x86_64-linux-ohos` 与 `aarch64-linux-ohos` 以 mcpp 自带的 LLVM 与 OpenHarmony SDK（API 20）的
  C 库构建，`import std` 可用；动态库可以由应用经 NAPI 载入；运行器是 QEMU 中的 OpenHarmony 7.0，缺省不启用。需要 mcpp 2027.1.2.1，更早的
  mcpp 取 0.2.1。CN 是标签的同一归档。mcpp-community/mcpp-platforms#7。
- **openkal-llvm-runtime 0.23.2：x86-64 映像里的 C++ 运行时不再使用栈指针之下的 128 字节。** 从 openkal 0.27.12 起计算中的程序可以被打断，Windows 打断时写到那里。其他不变。CN 是标签的同一归档。openkal-org/openkal-llvm-runtime#8。
- **llvm.libcxx 23.1.3.1：以 musl 为 C 库的系统。** libc++ 由头文件判断 C 库是不是 musl，OpenHarmony 的 `x86_64-linux-ohos` 与
  `aarch64-linux-ohos` 因此与 musl 的行配置相同，不需要为每一行单独写明。`llvm/` 与 23.1.3 相同。CN 是标签的同一归档。
- **openkal-musl 0.32.6：正在计算、不调用任何函数的程序也响应 Ctrl-C 与 `alarm`。** 需要 openkal 0.27.12 及各系统实现；在更早的实现上，处理函数仍在下一次调用时执行。映像在 x86-64 上不再使用栈指针之下的 128 字节。CN 是标签的同一归档。openkal-org/openkal-musl#17、openkal-org/openkal-musl#18。
- **openkal-image 0.10.13：映像能让自己的一个函数在另一个正在运行的上下文里执行（`kal_task_interrupt`）。** 使用它的映像在 x86-64 上以 `-mno-red-zone` 编译：Windows 打断上下文时写到栈指针之下。已发布的映像照常运行，格式不变。CN 是标签的同一归档。openkal-org/openkal-image#32。
- **openlifa.openhal 0.8.1（及 `openhal-conformance`）：画面的含义可以交给系统的读屏者。** 新增部分 `subject`：用户说明画面按哪种协议、对应哪个节点，有人读时得到一个连接。另存为得到的已有文件保持原内容，直到用户写入；用户为选择文件所用的编号从 2^63 起。CN 是标签的同一归档。openlifa/openhal#8。
- **openkal 0.27.12、openkal-linux 0.28.20、openkal-macos 0.25.13、openkal-windows 0.24.16：让一个函数在另一个正在运行的上下文里执行。** 新增 `kal_task_interrupt`：C 库据此能让计算中的程序响应 Ctrl-C 与 `alarm`（openkal-musl 0.32.6 起）。Windows 需要 Windows 11 或 Server 2022；更早的系统不声明此能力，行为不变。openkal-macos 同时修复：两个上下文同时创建副本后，程序不再收到结束请求。CN 是各标签的同一归档。openkal-org/openkal#16、openkal-org/openkal-linux#27、openkal-org/openkal-macos#20、openkal-org/openkal-windows#21。
- **openkal-image 0.10.12：副本刚开始时到达的结束请求不再丢失。** 映像写的 shell 里 `sleep 9 & kill $!` 立即结束后台任务。只需更新 okrun，映像不必重新构建；格式与加载器不变。CN 是标签的同一归档。openkal-org/openkal-image#31。
- **openkal-musl 0.32.5：结束请求也能到达 `fork` 的副本；带掩码的 futex、`socketpair`、`ioctl(FIONBIO)`；目录可以重读。** `sigaltstack` 的查询如 0.32.4 之前那样答 `ENOSYS`，Rust 的程序因此能到达 `main`。CN 是标签的同一归档。openkal-org/openkal-musl#16。
- **openlifa.opensal 0.8.4（及 `opensal-conformance`）：流上的消息由 openhal 0.8 说明。** 程序说与听的不变。CN 是标签的同一归档，逐字节核对。openlifa/opensal#6。
- **openlifa.openhal 0.8.0（及 `openhal-conformance`）与 openlifa.openferry 0.2.0。** openhal：另一台电脑的设备，以及视频的编解码；openferry：两台都在路由器后面的节点之间直连。CN 是标签的同一归档，逐字节核对。openlifa/openhal#7、openlifa/openferry#4。
- **mwrap 2027.1.1.1：`compat.curl` 8.24.0。** 取上游随发布给出的归档；Windows 有自己的配置（上游的 `config-win32.h` 从 8.22 起只接受 MSVC 2010 至 2013）；可以进入 ok 映像，TLS 由
  OpenSSL 提供，映像中不预设证书路径。8.21.0 保留，两个版本共用一份配置；`compat.eui-neo` 的 `network` 接受 `^8.21.0`。CN 是标签的同一归档。mcpplibs/mwrap#177、#178、#179。
- **openkal-image 0.10.11：结束请求也能到达映像的副本。** 映像写的 shell 里 `kill` 后台任务即结束它；被要求结束的程序不再往标准错误里写各任务在等什么，除非环境里有 `OKRUN_WAITS=1`。格式与加载器不变。CN 是标签的同一归档。openkal-org/openkal-image#30。
- **openkal 0.27.10、openkal-linux 0.28.19、openkal-macos 0.25.12：结束请求对程序的副本同样有效。** 接管结束请求是一个程序自己的事，它的副本（`kal_space_start`）是另一个程序，在自己询问之前没有接管过。接口不变。CN 是标签的同一归档。openkal-org/openkal#14、openkal-org/openkal-linux#26、openkal-org/openkal-macos#19。
- **openkal-image 0.10.10：`okld` 与 `okprof` 也作为 ok 映像发布。** 能自己启动映像的环境可以得知每一次启动（`okrun_options::starts_images`）。格式与加载器不变。CN 是标签的同一归档。openkal-org/openkal-image#28、#29。
- **openkal-linux 0.28.18：受限的启动有自己的主机名空间。** 名字起初与宿主相同，由启动它的一方从外面改；内核没有这一项时照旧启动。接口不变。CN 是标签的同一归档。openkal-org/openkal-linux#25。
- **openkal-linux 0.28.17：不给命名空间的系统上，构建的开销从 11 % 降到 8 %。** 常用的库的系统调用对一次启动中的所有程序只改写一次，x86_64 也如此；编译一个文件经过的信号从约 100 次降到 4 次。只影响
  特性 `linux-programs`，接口不变。CN 是标签的同一归档。openkal-org/openkal-linux#24。
- **openkal 0.27.9、openkal-linux 0.28.16、openkal-macos 0.25.11、openkal-windows 0.24.15、openkal-musl 0.32.4 与 openkal-image 0.10.9。** 几个上下文等同一件东西时，各自的时限都成立：此前后来的
  一个会越过自己的时限一直等。macOS 上把连接交给另一个程序后立即关闭，收到的不再是空的。映像的 C 库接受终止信号的处理函数，`alarm` 可用，文件的权限按惯例给出（0644、0755），内存小的机器上
  分配器少预留地址。openkal-platform 随新的 libokrt 另行更新。CN 是各自标签的同一归档。
- **compat.nv-codec-headers 12.1.14.1：** 增加国内镜像（mcpp-res-1），字节相同。
- **openkal 0.27.8、openkal-linux 0.28.15、openkal-macos 0.25.10、openkal-windows 0.24.14、openkal-musl 0.32.3 与 openkal-image 0.10.8。** 受限的程序在三个系统上都由系统限制在给它的文件、
  程序与网络之内：macOS 用沙箱，Linux 不给命名空间时用 Landlock（6.2 起），Windows 用 AppContainer。运行中才交给它的目录同样可用。一个 `okb` 可以放几个程序，按启动时的名字进入。映像里的程序能打开的
  目录不再限于 64 个。openkal-platform 随 libokrt 1.0.3 另行更新。CN 是各自标签的同一归档。
- **openlifa.opensal 0.8.3 与 openlifa.opensal-conformance 0.8.3：窗口可以经一条字节流显示在另一台设备上**（规范第 10 节）。**openlifa.openas 0.5.0：动作流**（规范第 10 节），由特性 `aflow` 选择。CN 是 mcpp-res-1 的同一归档。
- **marzer.tomlplusplus 3.5.3：短到三个字符的错误文本不再使程序结束。** 3.4.0 读到 `[}`、`[[[`、`m=[}` 时断言失败；定义了 NDEBUG 的构建中是未定义
  行为。3.5.3 与其他错误文本一样拒绝它们。模块另外导出 `get_line`、`is_string_like` 与 `format_flags` 的运算符。3.4.0 不变；依赖图中另有包要求 3.4.0
  时，以 `{ version = "3.5.3", override = true }` 选择它。CN 是 mcpp-res/tomlplusplus 的同一归档。
- **mcpplibs.tinyhttps 0.3.11：一台主机的多个地址同时尝试，建立连接只有一个时限。** 此前逐个尝试，每个地址各有完整的
  `connectTimeoutMs`：第一个地址不通的主机要多等十秒，四个地址都不通的要等四十秒。现在前一个失败或过了 250 毫秒就开始下一个，先接通
  的被采用（RFC 8305）；域名查询、各地址与 TLS 握手共用一个时限。新增 `Socket::connect_any`。CN 是 mcpp-res/tinyhttps 的同一归档。
- **mcpplibs.xpkg 0.0.81：平台是与版本并列的属性。** `linux`、`macosx`、`windows` 与 `openkal` 对等。新模块 `mcpplibs.xpkg.platform` 给出环境取包的平台顺序与一次请求由哪个平台回答，
  `mcpplibs.xpkg.format` 给出文件的格式、到本系统能启动的程序最短的运行器链与启动它的词。`deps = { runner = … }` 是启动一个包的程序的依赖，系统自己能启动该格式时不取。钩子得到
  `system.platform()`。格式版本不变。CN 是 mcpp-res/xpkg 的同一归档。openxlings/libxpkg#68。
- **mcpplibs.xpkg 0.0.80：配方写明钩子在自己的目录之外还需要什么，并向宿主索取文件。** 新的包键 `hook_access`（`"user"`、
  `"system"`）；`fs.download(url, { sha256 = … })` 与文件列表，由宿主下载并校验；规范增加含多个 openkal 程序的归档。`io.open`、
  `io.writefile` 写不成时向宿主记录。格式版本不变。CN 是 mcpp-res/xpkg 的同一归档。openxlings/libxpkg#67。
- **openkal-platform 0.34.7：openkal 0.27.7、openkal-linux 0.28.14、openkal-windows 0.24.13 与 openkal-image 0.10.7。** 映像可以给程序一个自己的根，而不要求边界。在 Linux 不给命名空间的系统上（Android，以及 `okrun --prepare` 之前的 Ubuntu），`okrun` 自己装入 Linux 程序并应答带名字的系统调用，不声称任何边界。Windows 上，在一个队列接受、在另一个队列等待的连接，发送进行时也能收到。映像链接的内容与 0.34.5 相同。CN 是 mcpp-res 下各仓库的同一归档（openkal a37aa371…、openkal-linux 78c7153b…、openkal-windows b5770e8d…、openkal-image 3fd4f044…、openkal-platform dfad1f9d…，已读回）。openkal-org/openkal#11、openkal-linux#21、openkal-windows#18、openkal-image#25、openkal-platform#24。

- **openlifa.opendesk 0.1.0 与 openlifa.opendesk-conformance 0.1.0。** 桌面对使用者（人与 Agent）的事实、操作与指向：操作以数据给出，另有给实现者的检验。
- **khronos.vulkan-hpp 1.4.357.2：openkal 构建不带 Vulkan 加载器。** ok 映像的驱动是程序的一部分，模块只需要头文件；Linux、macOS、Windows 不变。
  `compat.freetype`、`compat.harfbuzz`、`compat.libwebp`、`compat.quickjs-ng` 与 `taskflow.taskflow` 增加 `openkal` 块：映像的链接不指名系统库。
- **openlifa.opensal 0.8.0 与 openlifa.opensal-conformance 0.8.0。** 程序在与别人共用的屏幕上的表面：窗口、焦点、按键与文字、光标、剪贴板、拖放，以及给实现者的检验。图像、共享内存与按键的位置是 openlifa.openhal 0.7.0 的。CN 是 mcpp-res-1/opensal 的同一字节（已匿名读回）。openlifa/opensal#2。
- **openkal-platform 0.34.5：openkal 0.27.6 一组。** openkal-linux 0.28.13、openkal-macos 0.25.9、openkal-windows 0.24.12 与 openkal-image 0.10.4；libokrt、openkal-musl 与 openkal-llvm-runtime 同 0.34.4，映像链接的内容不变（两者的全局符号逐一比较，没有增减）。程序包中的运行器具有 0.27.6 新增的操作：目录中名字的改动可以落盘，目录可以监视，连接有时限；使用它们的映像在较早的 okrun 上也能运行，得到的回答是不支持。需要 mcpp 2026.12.26.1。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 b2d5f3d6…，已匿名读回）。openkal-org/openkal-platform#22。
- **OpenLifa 的五份规范：openlifa.openself 0.2.0、openlifa.openas 0.4.0、openlifa.openanet 0.1.0、openlifa.openferry 0.1.0、openlifa.openhal 0.7.0。** 每一份是规范与声明它的 C++ 模块，只用标准库。**openself**：没有人颁发的名字，每一句签名的话的同一种格式，以及 agent 换了程序、模型、机器或名字之后仍是同一个所凭的东西。**openanet**：agent 之间约定什么，一方所做的怎样由别人检验；它的两种插件的接口另为 `openlifa.openanet-criterion` 与 `openlifa.openanet-conversion`，以 openidl 描述。**openferry**：留到被取走为止的信，以及以名字相识的节点之间的路径。**openhal**：系统与桌面使用的设备，另有给实现者的检验 `openlifa.openhal-conformance`。**openas** 的 0.4.0 改变 0.2 的一处含义：授权写的是没有链的执行者时，不论由谁启动，对该名字都成立（5.2）；写明链的授权照旧决定。它另外增加系统的所有者、停止、其他系统的主体、以单位计的额度与令牌。测试成员各自使用其模块，openhal 的成员以它的检验程序检验一个设备来源。CN 是 mcpp-res 与 mcpp-res-1 各仓库的同一字节（已匿名读回）。
- **mcpp.plugins 0.33.1：库的 deb 与 rpm 安装它的模块清单。** mcpp 2026.12.31.1 打包带模块的库时写出清单
  （`interface/<名>.modules.json`），`dist-deb` 与 `dist-rpm` 把它放在模块接口旁，`.cps` 指向安装后的位置，CMake 4.3
  及以后由此使用已安装的包的模块。没有清单的包不变，所需的 mcpp 不变。CN 是 mcpp-res/mcpp-plugins 的同一归档。
- **mcpp.plugins 0.33.0：`layout-cargo` 与 `layout-xmake`。** 每次构建的产物另外放到 Cargo 或 xmake 的目录
  （`target/debug/`；`build/<平台>/<架构>/debug/`），引擎自己的 `target/<目标>/<profile>/bin/` 不变；写上 feature 即可，不需要
  `build.mcpp`。需要 mcpp 2026.12.29.1；更早的 mcpp 使用 0.32.0。CN 是 mcpp-res/mcpp-plugins 的同一归档。
- **mcpp.plugins 0.32.0：`dist-apple` 由机器给出签名的身份，并写出 `.ipa`。** `MCPP_DIST_APPLE_IDENTITY`、`MCPP_DIST_APPLE_PROFILE`
  与 `MCPP_DIST_APPLE_ENTITLEMENTS` 代替构建程序中的缺省值；`--format ipa` 归档签名后的设备程序；设备的运行器是 apple-device-tools
  0.2.0，接有多台设备而没有指明时拒绝并列出。最低 mcpp 不变（2026.10.30.1）。CN 是 mcpp-res/mcpp-plugins 的同一归档。
- **mtest 0.11.8（mtest、mcpplibs.mtest.capi / doctest / gtest / manifest）。** 库与两个适配器以 `[package] agent_skill_doc` 指明编写测试的说明，`mcpp info mcpplibs.mtest --agent-skill-doc` 输出它，此前输出仓库的 README。源码没有变化。CN 是 mcpp-res/mtest 的同一字节（sha256 4b1936ca…）。
- **openkal-image 0.10.4：openkal-ld、openkal-run、openkal-tools、openkal-bind、openkal-interface、openkal-plugin。** 绑定 openkal 0.27.6 新增的操作，运行器建立在 openkal-linux 0.28.12、openkal-macos 0.25.9 与 openkal-windows 0.24.12 之上。使用这些操作的映像在较早的 okrun 上也能运行，得到的回答是不支持；已发布的映像照常运行。文件格式与 libokrt 不变。CN 是 mcpp-res/openkal-image 的同一字节（sha256 fd770f47…，已匿名读回）。openkal-org/openkal-image#17、#22。
- **mcpplibs.os 0.4.27：在 openkal 映像中 `fs::sync` 使文件与名字持久。** 此前它报告成功而什么也不做：`write_atomic` 先落盘再改名，断电后名字可能仍指向旧文件。在 ext4 上于调用返回后立即断电，改名在 15 次中丢失 15 次，现在 15 次都在。目录由 openkal 0.27.6 的 `kal_fs_flush_dir` 落盘（需要 okrun 0.10.4）；加载器没有它时，在目录中建立、落盘并删除一个文件，对整卷只有一份日志的文件系统足够。接口不变，本机程序的行为不变，可建立在 openkal 0.27.4 及以后。CN 是 mcpp-res/os 的同一字节（sha256 e05461ae…，已匿名读回）。mcpplibs/os#50。

- **openkal 0.27.6、openkal-linux 0.28.12、openkal-macos 0.25.9、openkal-windows 0.24.12。** 一个目录中名字的改动可以落盘（`kal_fs_flush_dir`；`KAL_FS_PROP_DURABLE_NAMES` 声明断电后仍在）：先写旁边的文件、再改名的程序，此前没有办法使改名本身持久。另有不跟随链接的目录句柄（`KAL_DIR_NO_RESOLVE`）、替换文件时保留访问权（`KAL_RENAME_KEEP_ACCESS`）、按名字设置是否可写、监视目录、连接的时限，以及发往 IPv4 广播地址的消息的含义。三个实现同时接受 openkal 0.27.4 与 0.27.5，使用它们的工程不需要修改。**openkal-linux** 作为一台机器的第一个程序时，使系统时间与机器自己的时钟保持一致。openkal-image 0.10.4 与下一个 openkal-platform 在此之后，它们的发布以这些版本构建。CN 是 mcpp-res 各仓库的同一字节（已匿名读回）。openkal-org/openkal#9、#10，openkal-linux#14、#17，openkal-macos#13、#15、#16，openkal-windows#14、#17。
- **mcpplibs.cmdline 0.8.0：`agent_skills::options::topics` 与 `App::answer_words`。** 仅增加接口，0.7.0 的使用者不受影响；mcpp 2026.12.29.1 需要它。CN 是 mcpp-res/cmdline 的同一字节（sha256 9c9c7bb4…，已读回）。mcpplibs/cmdline v0.8.0。

### Fixed

- **索引的发布不再受 GitHub 单个 release 1000 个附件的上限影响。** 每次发布都向 `xlings-res/mcpp-index` 的滚动 release `latest` 增加一个归档，
  2026-12-31 达到上限后发布以 HTTP 422 失败。现在每次发布先移去 `latest` 中较早的归档，保留最新的 50 个；只移去在各自的 `v<version>` release 中
  有同一文件的，一次至多 100 个。客户端先读取的 `v<version>` 先发布，`latest` 的失败不再阻止 GitHub 的指针与 GitCode 的发布。
- **compat.libarchive：解包的线程不再改变进程的当前目录与文件权限掩码。** libarchive 每写一个条目，都会改变整个进程的当前目录（配置没有声明 `unlinkat` 时），并把权限掩码暂时设为 0：同时解包几个归档的程序因此报 `Could not chdir`，其他线程此时创建的文件人人可写。版本仍为 3.8.7，接口不变。mcpplibs/mwrap#175。
- **openkal-platform 0.34.6：openkal-image 0.10.5。** 程序包中的运行器在存不下准备好的数据时也能启动 `.okb`，它制作的 `.okb` 由较早的运行器也能启动；其余与 0.34.5 相同，映像链接的内容不变。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 870e6d41…，已读回）。openkal-org/openkal-platform#23。
- **openkal-image 0.10.5：`.okb` 在运行器存不下准备好的数据时也能启动。** 映像的数据跨过 64 KiB 的倍数，而运行器没有家目录或缓存只读时，`.okb` 一启动就访问越界：加载器把数据的最后一页整页映射，文件里跟在后面的字节成了程序的零初始化数据；单独的 `.oke` 到那里为止，因此没有表现。现在只映射数据填满的页，余下的复制；`okld bundle` 在每个映像后面补零，所以它写出的 `.okb` 由已发布的 okrun 也能启动。运行器建立在 openkal-linux 0.28.13 之上。CN 是 mcpp-res/openkal-image 的同一字节（sha256 968c91ed…，已读回）。openkal-org/openkal-image#23。
- **openkal-linux 0.28.13：32 位程序的两项操作不再被拒绝。** 0.28.12 中，32 位的程序取得一个不跟随链接的目录句柄（`KAL_DIR_NO_RESOLVE`），以及把一个描述符交给另一个程序，都以失败告终：前者因内核不接受标志的组合，后者因控制消息多了四个字节。操作只是被拒绝，并没有跟随链接；64 位的程序不受影响，okrun 与已发布的映像不变。它的 CI 自此在 i686 上运行整套检验。CN 是 mcpp-res/openkal-linux 的同一字节（sha256 38227fde…，已匿名读回）。openkal-org/openkal-linux#19。
- **索引的发布按站点各自完成。** 此前先向两个站点上传，再更新两个指针：GitCode 的一次上传停住二十分钟时，所有客户端都读旧索引。
  现在每个站点依次上传、读回核对、更新自己的指针，GitHub 在前；GitCode 的一次上传以 120 秒为限。
- **`compat.hiredis` 1.2.0 与 1.5.0 可以编译。** 公开头文件（`mcpp_generated/public`）写死了 1.5.1 归档的目录名，而所有版本共用一个 `mcpp` 段，使用 1.2.0（`compat.redis-plus-plus` 依赖的版本）或 1.5.0 的工程以 `hiredis-1.5.1/hiredis.h: No such file or directory` 失败。现在头文件按解开的版本转发；三个版本的 `revision` 升为 2，归档不变。新增 `tests/standalone/versions/compat.hiredis`，逐版本构建并运行。
- **openkal-platform 0.34.4：libokrt 1.0.2。** openkal 映像的标准库取自 libokrt 的头文件，0.34.3 提升的运行时版本只用于 `sysroot = "source"` 与本机目标；libokrt 1.0.2 以 openkal-llvm-runtime 0.23.1 构建，由各段拼接出的名字在映像中也保留它的卷。其余与 0.34.3 相同。需要 mcpp 2026.12.26.1。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 02a40540…，已读回）。openkal-org/openkal-platform#21。
- **openkal-platform 0.34.3：openkal-llvm-runtime 0.23.1。** 由各段拼接出的名字保留它的卷；其余与 0.34.2 相同。需要 mcpp 2026.12.26.1。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 801867ab…，已读回）。openkal-org/openkal-platform#20。
- **openkal-llvm-runtime 0.23.1：由各段拼接出的名字保留它的卷。** `fs::path("C:") / "/"` 的结果是 `/`：把 `C:/Users/x` 拆成各段再依次拼接得到 `/Users/x`，在 Windows 上是当前盘上的名字，家目录在 `C:`、工作目录在 `D:` 时因此找不到它。现在 `X:` 之后接以任一分隔符开头的名字，结果是该卷上的名字。CN 是 mcpp-res/openkal-llvm-runtime 的同一字节（sha256 988367e6…，已读回）。openkal-org/openkal-llvm-runtime#7。
- **mcpplibs.os 0.4.26：盘根中可以启动程序。** `fs::locate` 在名字成为绝对名字之前就去掉末尾的分隔符：`C:/` 成为 `C:`，随后被当作工作目录中的名字，因此在盘根中启动任何程序、以及工作目录为盘根的程序启动任何程序都以失败告终。现在末尾的分隔符在名字成为绝对名字之后才去掉。CN 是 mcpp-res/os 的 0.4.26，与 GitHub 的归档逐字节相同（sha256 24fb82cd…，已读回）。mcpplibs/os#51。
- **mcpplibs.os 0.4.25：含有无目标链接的目录可以复制。** `fs::copy_tree` 询问链接指向什么，以便在 Windows 上建立正确种类的链接，并把“没有目标”当作复制失败：目录复制到该链接为止，调用返回 `io`。现在链接原样建立。工具链含有这种链接，例如 `musl-gcc` 与 `libglvnd` 的装入器路径。CN 是 mcpp-res/os 的 0.4.25，与 GitHub 的归档逐字节相同（sha256 9305325c…，已读回）。mcpplibs/os#48。
- **openkal-platform 0.34.1：映像如何结束，初始化函数得到什么，以及没有控制台的启动者。** 平台取 libokrt 1.0.1、openkal-musl 0.32.1 与 openkal-windows 0.24.11：有线程存活的映像在 okrun 0.10 之前的运行器下能够结束；由快照启动的映像按程序的方式结束，尚未开始的线程不再失去它的栈；初始化函数得到自己这次启动的回答；没有控制台的程序所启动的程序仍有输出。需要 mcpp 2026.12.26.1。
- **openkal-windows 0.24.11：由没有控制台的程序启动的程序仍有启动者的流。** 自 0.24.7 起，服务、桌面程序或 wine 下的程序启动另一个程序且未写明流时，其输出丢失。
- **openkal-musl 0.32.1：映像如何结束，以及初始化函数得到什么回答。** 有线程存活的映像在 okrun 0.10 之前的运行器下能够结束；由快照启动的映像(除第一次以外的每次启动)按程序的方式结束；初始化函数读文件、询问当前目录或写出一行时，得到的是本次启动的回答，此前第二次启动起得到的是空表的回答。
- **`compat.lua`：只在系统有共享库的目标上启用 C 模块的动态装入。** 此前除 Windows 与 macOS 以外一律定义 `LUA_USE_LINUX`；以 openkal、Web 与裸机为目标时改为 `LUA_USE_POSIX`，`package.loadlib` 答以没有启用动态库。openkal 的映像因引用 `dlopen` 而要求 okrun 0.10.0，持有 Lua 而从不装入 C 模块的程序（xlings、mcpp）没有这一需要。
- **`chriskohlhoff.asio` 在 `x86_64-windows-gnu` 上链接 `ws2_32`、`mswsock` 与 `bcrypt`。** asio 以 `#pragma comment(lib)` 为 MSVC 指定这三个库,MinGW 不读该指令;条目只对 `env = "gnu"` 的 Windows 加上 `-l` 词,MSVC 路线不变(mcpp-community/mcpp#1138)。

### Changed

- **openkal-platform 0.34.2：openkal-image 0.10.3。** 同一程序在 x86-64 与 AArch64 主机上构建得到同一个映像；只有函数的库以映像发布时有接口。其余成员同 0.34.1。
- **携带生成代码的描述只写编译器读取的内容，构建结果不变。** `compat.ffmpeg` 的源文件按目录以模式列出，配置只保留源码读取的定义，348 KB 降为 146 KB(`tools/compat-ffmpeg/gen_multiplatform.py`)。来自 mwrap 的 ncurses、libpcap、libnl、liboqs、tinycc 与 libidn2 去掉生成代码的注释与排版，许可声明与 `#line` 保留(mwrap 的 `tools/compact_descriptor.py`)。新旧描述的每个目标文件比较相同：FFmpeg 在 Linux、Windows(x86_64、aarch64，Clang 与 cl.exe)与 macOS 上，其余在 Linux x86_64 上。
- **`opencv.opencv` 5.0.0.1：增加 aarch64 的 Linux 与 Windows，并带 NEON。** API、模块与特性不变。Linux 上按处理器选用点积与半精度的实现；Windows ARM64 以 Clang 按 Visual Studio 的 ABI 构建，项目写明 `llvm`。
- **`compat.ffmpeg` 与 `opencv.opencv` 5.0.0.1 写明预构建包，各有五个系统。** 写 `try-prebuilt = true` 的工程直接链接 `xim:ffmpeg-dev@8.1.2` 与 `xim:opencv@5.0.0.1`；FFmpeg 的 Linux 归档要求 glibc 2.33。Windows ARM64 上两者由 Clang 制作，工程以 `llvm` 构建时取用。
- **`prebuilt.yml` 增加输入 `sysroot`：** Linux 的库以所写的 C 库制作，例如 `xim:glibc@2.34`；不写时为工具链自带的 glibc。
- **`compat.ffmpeg` 支持 aarch64 的 Linux 与 Windows，并各带 NEON 汇编。** 每个系统的配置头按架构分支，架构自己的源文件在 `target_cfg` 中。Windows ARM64 与发行的做法一致：由 Clang 按 MSVC ABI(或 MinGW)汇编 FFmpeg 的 `.S`；cl.exe 不读 GNU 汇编，自动取不含汇编的配置，只编译 C。Windows 的系统库改以名称写在 `runtime.libraries`，cl.exe 因而也能链接。x86_64 与 macOS 的配置和源文件集合不变(逐项核对)。测试增加处理器指令集已启用的断言，以及一次 MPEG-4 编码再解码。生成步骤为 `tools/compat-ffmpeg/gen_config.sh`(每个目标一份快照)与 `gen_multiplatform.py`；只写单一平台的 `gen_descriptor.py` 删去。
- **版本条目中写明、改动或去掉 `mcpp_prebuilt` 不需要 `revision`。** 这一行指明预构建包在哪里，不是该版本归档的一部分；`xpkgindex-update` 比较已有版本时不计它，其余字段的改动仍须提升 `revision`。
- **`prebuilt.yml`：库为每种 C++ 标准库各做一份，试用的步骤与使用者的相同。** 一条腿供制作它的标准库及其后续版本使用，因此每种标准库以最低的工具链制作（`made_with` 可另行指定），并以各自允许的最旧与最新的工具链试用。试用有自己的 mcpp 主目录：包按将来的条目写入一份 xim 索引，由 mcpp 从本地的服务取得，机器的 xlings 与主目录不受影响。
- **`compat.sqlite3` 写明以 openkal 映像发布时的接口。** 头文件、可变参数的字数与本构建不定义的名称写在 `openkal` 块的 `metadata`，只供制作接口的程序读取；其他目标的构建不变。`compat.libgit2` 与 `compat.trantor` 随 mwrap 同步。
- **openkal-macos 0.25.6：有图形设备的程序可以在沙箱里启动另一个程序。** 沙箱规则此前在为启动而复制出的进程里编译，编译器写系统日志，而程序加载图形设备后，日志的记录不在复制出的进程里：每次受限启动都被 SIGSEGV 结束。现在规则在调用者中编译，复制出的进程只应用它。0.25.5 未发布。CN 是 mcpp-res/openkal-macos 的同一字节（sha256 c896081a…，已读回）。openkal-org/openkal-macos#10。
- **给没有 CN 备份的版本补上 gitcode 镜像（189 条版本记录，110 个描述符）。** 镜像与 GLOBAL 逐字节一致（上传后匿名下载核对 sha256）。`url` 改为 `{ GLOBAL, CN }`，`sha256` 不变，`revision` 加一。`pkgs/mwrap-compat/` 的四条（`libuv` 1.48.0、`opencl-runtime` 三个旧版本）归档已传到 `mcpp-res`，描述符随 mwrap 下一次同步更新。三个上游地址已经 404、取不到归档，保持原样：`huxerui.interaction` 0.2.0、`huxerui.map` 0.1.0、`aimol.tensorvia-cpu` 0.2.3。
- **CI 的 mcpp 由 2026.12.13.2 改为 2026.12.27.1**（validate、xpkgindex-update）。从 2026.12.20.1 起发布不再有分平台的归档，只有一个跨平台的 openkal bundle。**各作业一律以 `mcpp-community/setup-mcpp` 安装 mcpp**，`tools/ci/install_mcpp.sh` 与 openkal-compat 中手写的下载删去；工作流写明 builtin 提供者，登记处仍在缓存所覆盖的 `~/.mcpp`。`mcpp_version` 输入以另一个发布，或以 mcpp 的一次 CI 运行所构建的候选（`run:<编号>`）清扫工作区。xlings 成为引擎的库：Windows 上升级自带 xlings、安装 `xim:curl@8.21.0` 的步骤删去；LLVM 工具集的三个消费者回到 macOS 分片，`llvm-native` 作业删去。该版打出的程序保留可执行位（mcpp-community/mcpp#1113），引擎不依赖机器上的 xlings 启动（mcpp-community/mcpp#1114）。
- **`compat.gsl` 只在声明了 `xim:make` 的 linux 行查找它。** 从 mcpp 2026.12.20.1 起，询问没有声明的依赖是错误，此前回答 nil。
- **`compat.openssl`、`wellwei.libmysqlclient`、`compat.mysql-connector-cpp` 改为源码包，三个安装钩子删掉。** 归档由 mcpplibs/openssl、mcpplibs/libmysqlclient、mcpplibs/mysql-connector-cpp 发布，随使用者的工具链一起编译；使用者的 `mcpp.toml` 与代码不变。OpenSSL 四个版本都带汇编（x86_64 / aarch64 的 Linux 与 macOS），默认特性 `optimized`。已发布版本换了归档，`revision` 加一，已装过的机器重装一次。MySQL 两个包在 Linux 上需要 glibc：aarch64 的默认 gcc 是 musl 目标，用 llvm。
- **`tests/` 按类别整理，CI 脚本移到 `tools/ci/`。** `tests/examples/` 改为 `tests/members/`，`tests/mwrap/` 改为 `tests/members/mwrap/`；逐版本工程在 `tests/standalone/versions/`，openkal 测量在 `tests/standalone/openkal/`，静态检查在 `tests/lint/`，数据表在 `tests/data/`。约定见 `tests/README.md`。在途分支需要 rebase。
- **CI。** PR 的新提交取消旧运行；`every-listed-version` 只安装改动可能改变的版本（注释改动不安装）；gRPC 安装模板只在 gRPC / protobuf 描述符或检查脚本改动时运行；48 个安装归档检查步骤合为 `tests/data/installed-templates.tsv` 的数据行；`openssl-versions` 改为按描述符读版本的通用 `package-versions`。

### Added

- **`compat.rknn` 2.5.0 与 2.3.2:Rockchip RKNN NPU 运行时 C API(Linux aarch64)。** 绑定 `airockchip:rknn-runtime`,即瑞芯微仓库里的原文件,本索引与镜像都不转存;许可为 `LicenseRef-Rockchip-RKNN-License`。
- **`compat.openvino` 2026.5.1：OpenVINO 官方 C/C++ 推理运行时 SDK。** 封装 Intel 从 openvinotoolkit/openvino 2026.5.1 标签（提交 ab249a03430）构建的官方预构建包：头文件、C/C++ 运行时、CPU 插件、IR/ONNX/Paddle/PyTorch/TensorFlow 前端与内置 oneTBB；目前提供 Linux x86_64 与 Windows x86_64。二进制按 Intel OpenVINO Distribution License 发布，头文件为 Apache-2.0，许可文件随包部署。Linux 要求 `mcpp:c++-abi=libstdc++`（官方按 gcc/libstdc++ 构建），合并内置 oneTBB 并设 `DT_RPATH=$ORIGIN`。Windows 上 `install()` 修补 `openvino/core/except.hpp` 一处 `return arg;` 为显式左值转换，避免 C++23 隐式移动（P2266）在 Clang 下编译失败。macOS arm64 归档已核对 sha256，但下载器在 macOS 不信任 storage.openvinotoolkit.org 的 Sectigo 根证书，暂缓接入。测试成员 `openvino` 校验版本、CPU 设备并用 CPU 执行一次 Add 推理。暂无 CN 镜像与自动更新：归档文件名含构建号与提交哈希，没有按版本替换的固定模板。
- **openkal-image 0.10.3：openkal-ld、openkal-run、openkal-tools、openkal-bind、openkal-interface、openkal-plugin。** 没有类、只有函数的库以映像发布时也有接口，此前其他系统的程序用不了它。映像的基址与 build-id 取自它被装入的字节，不再含符号表：在 x86-64 与 AArch64 主机上构建的同一程序是同一个映像。openkal-org/openkal-image#20。
- **首批预构建包：10 个版本条目写明 `mcpp_prebuilt`。** 本仓库的 protobuf 35.1、gRPC 1.83.0、OpenCV 5.0.0，以及来自 mwrap 的 abseil、c-ares、OpenSSL 3.5.1、re2、sqlite3、SQLiteCpp、zlib。依赖上写 `try-prebuilt = true` 的项目在适用时链接已发布的库，不适用时从源码构建并说明原因；不写的项目与旧版 mcpp 不受影响。系统为 Linux(x86_64、aarch64)、macOS 与 Windows(x86_64、aarch64)：gRPC 不含 Windows，OpenCV 为 Linux x86_64、macOS 与 Windows x86_64。
- **`prebuilt.yml` 按所在分支的描述制作一个包**，可带依赖者要求的特性(`features`)，并可从尚未合入的 xim-pkgindex 分支读取依赖的条目(`xim_ref`)，因此一组相互依赖的包在每个索引各用一个 PR。增加 Windows ARM64，以 Visual Studio 的编译器制作；映像在该系统上暂不试用(mcpp-community/mcpp#1152)。`docs/prebuilt.md` 写明各系统以什么工具链制作以及原因。
- **openkal-platform 0.34.0：镜像的标准库是 libokrt，只构建一次。** C 库、C++ 运行时与编译器的运行时由 `xim:libokrt-dev@1.0.0` 供给，项目只编译自己的源文件；`sysroot = "source"` 仍从源码构建这些层。以镜像发布的库带有供 Linux、macOS 与 Windows 程序使用的接口（`openkal-interface`），插件的包在平台的版本组里。包内的运行器在 Windows 上给镜像的主线程 8 MiB 的栈，此前是 1 MiB，用尽时程序没有任何输出就结束。需要 mcpp >= 2026.12.26.1；0.33 的各版本不变。
- **openkal-image 0.10.2：受限的程序得到映像旁经链接给出的运行时。** xlings 只安装一份 `libokrt.okso`，由各包旁的 `lib/<架构>/` 链接过去；插件以 `confined` 打开时，或映像以受限方式启动自己时，此前报告找不到它。只含映像的目录才会被授予，链接因而不能把其他文件交给插件。CN 是 mcpp-res/openkal-image 的同一字节。openkal-org/openkal-image#18。
- **openkal-plugin 0.10.1：C 与 C++ 程序的插件（模块 `openkal.plugin`）。** openkal-image 的成员包，与它同一标签、同一归档。插件是提供 openidl 所描述接口的 ok 映像，宿主在本进程、另一进程或受限进程中打开它。需要 mcpp >= 2026.12.26.1。
- **openkal-image 0.10.1：openkal-ld、openkal-run、openkal-tools、openkal-bind、openkal-interface。** 运行镜像的程序以特性 `program` 向 openkal-run 要一个线程的栈，Windows 上写进可执行文件的头；`okrun` 自 0.5.2 起已有这个栈，平台的载体此前没有。
- **openkal-windows 0.24.9：耗尽的栈得到报告。** 每个线程为报告保留 64 KiB；此前进程以 `STATUS_STACK_OVERFLOW` 结束，没有一句话。
- **版本条目可以用 `mcpp_prebuilt` 指明预构建包(mcpp SPEC-014 §4.11)。** 写 `try-prebuilt` 的项目链接已发布的库,其余项目与旧版 mcpp 照旧从源码构建。CI 对每一行核对 xim 索引有所指版本,并在 Linux(x86_64、aarch64)、macOS、Windows 上让 mcpp 实际取用(`tools/ci/check_prebuilt.py`)。新工作流 `prebuilt.yml` 制作、试用并(按要求)发布预构建包,写出给 xim-pkgindex 的条目与本索引的行(`docs/prebuilt.md`)。本索引的 mcpp 下限不提高。
- **openkal-image 0.10.0：openkal-ld、openkal-run、openkal-tools、openkal-bind，以及新的 openkal-interface。** 一个进程只有一个加载器：运行器打开的、镜像依赖的与镜像自己打开的共用一张表，同样的内容只加载一份，被替换的文件是另一个镜像。Linux、macOS 与 Windows 的程序可以在自己的进程里使用镜像中的库（`openkal-run` 的 `native`），经由库自己的头文件或模块（openkal-interface，`mcpp pack` 使用它）。`okld abi` 记录并比较一个库的接口。调试器与 `perf` 能看到镜像。此前发布的镜像照常运行。CN 是 mcpp-res/openkal-image 的同一字节（sha256 123975f0…，已读回）。openkal-org/openkal-image#14。
- **openkal-image 0.9.3：`okrun --unprepare`。** 撤回 `okrun --prepare` 安装的内容；Linux 上的 `okrun` 建在 openkal-linux 0.28.10 之上。CN 是 mcpp-res/openkal-image 的同一字节（sha256 98e84650…，已读回）。openkal-org/openkal-image#15。
- **openkal-musl 0.32.0：一个进程只有一个加载器，镜像只带它用到的部分。** 镜像中的 `dlopen` 一族询问进程的加载器（okrun 0.10.0），插件与程序因此共用已加载的库；关闭的镜像写出它的流、关闭它的描述符、等待它的线程；只含一次加法的镜像由 730 KB 降到 30 KB 以下。指定端口的 `bind` 立即取得端口，`getsockname` 在 `listen` 之前就给出真实端口，端口被占用、无人监听等错误以各自的 POSIX 错误号回答（openkal-org/openkal-musl#10）。`fcntl(F_GETLK)` 回答锁是否可得，`__cxa_finalize` 真正结束镜像。需要 openkal 0.27.5 与 openkal-ld 0.10。CN 是 mcpp-res/openkal-musl 的同一字节（sha256 27ef3c16…，已读回）。openkal-org/openkal-musl#8、#9。
- **openkal-llvm-runtime 0.23.0：C++ 对象与异常可以在一个进程的多个镜像之间传递。** 镜像中的类型以名字相等，异常留住抛出它的镜像直到销毁，另一份运行时的异常只由 `catch (...)` 接住并由它自己释放。建在 openkal-musl 0.32 之上。CN 是 mcpp-res/openkal-llvm-runtime 的同一字节（sha256 00d17da2…，已读回）。openkal-org/openkal-llvm-runtime#6。
- **openkal 0.27.5、openkal-linux 0.28.9 与 0.28.10、openkal-macos 0.25.7、openkal-windows 0.24.8。** 供其他程序使用的库可以声明进程是借来的（`openkal_process_lent`）：信号的处理、目录与具名值保持那个程序安排的样子；可以询问锁是否可得而不取得它（`KAL_LOCK_ASK`）；端口被占用、无人监听、本机没有的地址各有自己的错误。**openkal-linux 0.28.10** 另外让一棵共享的树成为虚拟机的根，给受限程序的终端一个名字（`/dev/console`），并能撤回管理员准备的内容（`okrun --unprepare`）。**openkal-windows 0.24.8** 中，在已有名字上创建链接会替换它，此前报告成功而什么也没有改变；挂载在目录上的卷是目录。CN 是 mcpp-res 各仓库的同一字节（已读回）。openkal-org/openkal-linux#12、#13，openkal-macos#9，openkal-windows#11。
- **openlifa.openidl 0.2.1 与构建插件 openlifa.openidl-gen。** 接口是模块中一个只有虚函数的类；生成器用反射读取作者写的声明，写出两侧的代码、值的编码与接口的描述。生成的文件随接口的包一起提供，使用者不需要生成任何东西；生成需要 GCC 16。CN 是 mcpp-res-1/openidl 的同一字节（sha256 79f52eb8…，已读回）。openlifa/openidl#1、#2。
- **openkal-image 0.9.2：openkal-ld、openkal-run、openkal-tools、openkal-bind。** Windows 上的 `okrun` 建在 openkal-windows 0.24.7 之上；没有新绑定的名字，镜像写明的运行器版本不变，此前发布的镜像照常运行。CN 是 mcpp-res/openkal-image 的同一字节（sha256 76dfca74…，已读回）。openkal-org/openkal-image#13。
- **openkal-windows 0.24.7：单元的限额由任何持有它的程序设定，控制台只属于连着它的程序。** 此前第二个持有者设定内存限额被拒绝；控制台的流随消息送出后到达的是别的控制台，现在回答不支持；没有控制台的程序启动别的程序时不再弹出窗口；控制台上的中断不再结束输入，并只属于得到前台的单元。CN 是 mcpp-res/openkal-windows 的同一字节（sha256 c40c0600…，已读回）。openkal-org/openkal-windows#10。
- **mcpplibs.os 0.4.24：保留的目录里，文件写完才算写入。** `fs::kept::pending` 此前在写入开始时就把文件算作已保存，页面在这时关闭会丢掉它；现在直到存储写完才不再计入。存储拒绝的写入（配额已满、存储不可用）保持待写，并在下一次查看时重写。
- **mcpplibs.os 0.4.23：程序已加载的库的文件（`library::loaded_files`）。** 由加载器回答：Linux 上是 `dl_iterate_phdr`，macOS 上是 dyld 的列表，Windows 上是进程的模块；每个文件是解析过链接的绝对路径，按加载器的次序，不含程序自身的文件；程序不加载库时为空。CN 是 mcpp-res/os 的 0.4.23，与 GitHub 的归档逐字节相同（sha256 d6adfb72…，已读回）。mcpplibs/os#46。
- **openkal-macos 0.25.4：文件有多个名字（硬链接）的程序，得到的始终是启动它的那个名字。** 0.25.3 起以内核的记录回答 `kal_env_image`，该记录属于文件，给出最近一次查到的名字：同一文件的另一个名字被启动后，程序得到的名字随之改变。CN 是 mcpp-res/openkal-macos 的同一字节（sha256 ce910e08…，已读回）。openkal-org/openkal-macos#8。
- **openkal-platform 0.33.14：openkal-musl 0.31.5。** 镜像在小进程号下（容器中）不再偶发地在结束时崩溃；其余成员同 0.33.13。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 15369805…，已读回）。openkal-org/openkal-platform#16。
- **openkal-musl 0.31.5：没有线程取得第一个上下文的编号。** 线程自 2 起编号，而第一个上下文以环境给出的编号为名，在 Linux 上是进程号；启动过的线程数达到自己进程号的程序（容器中的进程号很小）有两个上下文同号，偶尔在线程或程序结束时崩溃。线程现在自 2^29 起编号。CN 是 mcpp-res/openkal-musl 的同一字节（sha256 eab662a6…，已读回）。openkal-org/openkal-musl#7。
- **openkal-linux 0.28.8：关闭了标准输入的程序能接收随消息送来的流。** 收到的流取得最小的空闲号，此时为 0；0.28.7 把它当作“没有空间”，丢掉整条消息并回答 `kal_err_no_memory`。CN 是 mcpp-res/openkal-linux 的同一字节（sha256 a2b4e815…，已读回）。openkal-org/openkal-linux#11。
- **openkal-platform 0.33.13：openkal 0.27.4 一组。** openkal 0.27.4、openkal-linux 0.28.7、openkal-macos 0.25.3、openkal-windows 0.24.6、openkal-musl 0.31.4 与 openkal-image 0.9.1；目标、约定与运行要求不变，不导入 0.27.4 新名字的镜像仍由 okrun 0.8.0 及以后运行。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 fb60f4f7…，已读回）。openkal-org/openkal-platform#14。
- **openkal-image 0.9.1：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 绑定 openkal 0.27.4 新增的名字；此前发布的镜像照常运行，导入其中任一名字的镜像写明需要 okrun 0.9.1。以 `KAL_SPAWN_STARTS_IMAGES` 启动的程序（包括 shell）能像启动程序一样启动镜像；受限的程序仍能打开自己的镜像；`okrun --prepare` 供管理员在 Ubuntu 23.10 及以后执行一次。CN 是 mcpp-res/openkal-image 的同一字节（sha256 f0f19595…，已读回）。openkal-org/openkal-image#12。
- **openkal-musl 0.31.4：文件带着创建时要求的执行权限。** `open(path, O_CREAT, 0755)` 创建的文件可以执行，链接器写出的程序与 `std::filesystem::copy_file` 的副本因此能启动；需要复制的 `rename` 以 `EXDEV` 拒绝；`st_ctim` 是系统最后改动文件的时间；在 Windows 上指向目录的符号链接是目录的链接。CN 是 mcpp-res/openkal-musl 的同一字节（sha256 df4c24c9…，已读回）。openkal-org/openkal-musl#5。
- **openkal 0.27.4、openkal-linux 0.28.7、openkal-macos 0.25.3、openkal-windows 0.24.6。** 为运行不受信任的程序增加：保留其程序的单元（列出、暂停、恢复、引用）、授予的目录以其名字可见、自己的网络、改动分开保存的目录、队列中的发送；均由实现声明或拒绝，0.27.3 的号码与含义不变。**openkal-linux：** 程序得到自己的名字（`AT_EXECFN` 为 `/dev/fd/<n>/<名字>`），Ubuntu 26.04 的 coreutils 因此能被直接启动（openxlings/xlings#788）。**openkal-windows：** 只读文件的名字可以移除或让给另一个文件，被替换的文件可以是打开的；链接的种类按重解析标记判定。**openkal-macos：** 修改时间精确到纳秒，落盘以 `F_FULLFSYNC` 完成。CN 是 mcpp-res 各仓库的同一字节（已读回）。openkal-org/openkal#7、openkal-linux#10、openkal-macos#7、openkal-windows#9。
- **`compat.fcitx5` 5.1.12。** Fcitx5 的 `Fcitx5Utils` 共享库，以及可选的 `config` 特性（`Fcitx5Config` 的非 DBus 源）。目前只提供 Linux。依赖 `compat.fmt` 12.2.1；安装时把 `log.cpp` 里已从 fmt 12 移除的 `fmt::localtime` 换成 `localtime_r`，并在 `eventloopinterface.h` 补上 `<time.h>`，使 `clockid_t` 在 libc++ 下可见。
- **openkal-platform 0.33.12：openkal-musl 0.31.3。** 镜像在 Windows 上能打开 git 仓库；其余成员同 0.33.11。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 a5ca2ff5…，已读回）。openkal-org/openkal-platform#15。
- **openkal-musl 0.31.3：`realpath` 回答卷下的每一个名字。** 以分隔符结尾、或含 `.` 与 `..` 的名字（`C:/a/`、`C:/a/../b`）此前在 Windows 上被拒绝，镜像里的 libgit2 因此打不开任何仓库；现在给出其规范名字。CN 是 mcpp-res/openkal-musl 的同一字节（sha256 5b8a9ec7…，已读回）。openkal-org/openkal-musl#6。
- **openkal-platform 0.33.11：openkal 0.27.3、openkal-image 0.9.0 与 openkal-musl 0.31.2。** 以 openkal 0.18 起各版本构建的镜像都能由其运行器运行；镜像写明它需要的 openkal 版本，运行器缺少所导入的名字时在镜像执行之前拒绝。平台的 `runner` 另陈述两个键：`package`（提供运行器的包，`xim:okrun`）与 `floor`（询问镜像所需最低版本的工具），mcpp 2026.12.24.1 的 `mcpp pack` 据此在包与索引条目中写出依赖；更早的 mcpp 指名这两个键并忽略它们。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 369c708b…，已读回）。openkal-org/openkal-platform#13。
- **openkal-musl 0.31.2：镜像以 openkal-ld 0.9 加载其他镜像。** 其加载库的读取器认识"镜像需要的 openkal 版本"这一注记；此前的范围只接受 0.8，一个版本组无法同时含有它与 openkal-image 0.9.0。程序所见不变。CN 是 mcpp-res/openkal-musl 的同一字节（sha256 914be52b…，已读回）。openkal-org/openkal-musl#4。
- **openkal-image 0.9.0：一个版本的 okrun 能运行的镜像，其后的版本都能运行。** openkal 0.27 取代了 43 个名字，0.8 的运行器因此拒绝导入其中任一名字的镜像；它们重新绑定，各经适配转到后继，以 openkal 0.18 至 0.26 构建的镜像照常运行。镜像以注记（类型 6）写明它需要的 openkal 版本；缺少某个名字的运行器在镜像的任何代码运行之前拒绝，并给出所需版本与取得办法。`okrun --version [--format json]` 给出运行器的版本与台账版本。CN 是 mcpp-res/openkal-image 的同一字节（sha256 7fbdbe45…，已读回）。openkal-org/openkal-image#11。
- **mcpplibs.tinyhttps 0.3.10：TLS 改用 Mbed TLS 3.6.8（范围 `^3.6.8`）。** 此前精确钉在 3.6.1；其后的 3.6.2 到 3.6.8 修复了 51 个已公布的漏洞。范围写法使一次构建可以同时含有它与 `compat.libgit2`（要求 `^3.6.8`），此前被拒绝为版本不可调和。调用者无须改动。CN 是 mcpp-res/tinyhttps 的同一字节（sha256 0c176c38…，已读回）。mcpplibs/tinyhttps#32。
- **openkal 0.27.3：构建好的镜像所能导入的名字只增不减。** 新增台账 `IMAGE-SURFACE.txt`：自 0.18.0 起每个版本有过的名字，连同 0.27 取代的四十三个及其后继；检查脚本以发布标签核对，删去一行即失败。规范第 8、12 条把源接口与镜像边界分开，注记类型 6 写明镜像需要的版本。声明不变，消费者与各实现不受影响。CN 是 mcpp-res/openkal 的同一字节（sha256 5569a4da…，已读回）。openkal-org/openkal#6。
- **mcpplibs.os 0.4.22：库为程序保留的东西保留到进程结束。** 供给目录的表、量过的卷、保留的目录与终止请求的来源此前随程序的静态对象销毁，仍在运行的线程为文件取名时会读到已释放的内存。CN 是 mcpp-res/os 的 0.4.22，与 GitHub 的归档逐字节相同。
- **mcpplibs.tinyhttps 0.3.9：`connectTimeoutMs` 在 openkal 之上也约束 TCP 连接。** 那里的 C 库的 `connect` 在非阻塞套接字上也要等到结果才返回，遇到不应答的地址，10 秒的上限实际是两分钟（Linux）；现在这次调用在自己的线程上进行，到时即不再等待，停止请求同样立即生效。解析器已给出地址时，不再另行查询名称服务器并对同一地址再等一次。CN 是 mcpp-res/tinyhttps 的同一字节（sha256 7f35f36c…，已读回）。
- **`compat.polyclipping` 6.4.2 与 `compat.paddle-inference` 3.3.1。** Clipper 多边形裁剪库，以及 Paddle Inference 官方 CPU C++ SDK。`compat.paddle-inference` 目前只提供 Linux x86_64，并要求 `mcpp:c++-abi=libstdc++`：官方 SDK 按 gcc/libstdc++ 构建，`GetVersion()` 返回的 `std::string` 在 libc++ 下会链接失败。测试成员 `paddle-inference` 在 Linux 上陈述 gcc。
- **openkal-platform 0.33.10：openkal-image 0.8.6。** 以 ok 镜像运行的程序收到 Ctrl-C 时，运行器不再向终端写出各任务所在的调用。其余成员同 0.33.9。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 1700a158…，已读回）。openkal-org/openkal-platform#12。
- **mcpplibs.mwrap.mysql-connector-cpp 26.7.0.1：MySQL Connector/C++ 的 C++23 模块封装。** `import mcpplibs.mwrap.mysql_connector_cpp;` 给出 X DevAPI、其 C API 与宏常量，`jdbc` 特性加 JDBC；链接的是 `compat.mysql-connector-cpp` 26.7.0。Linux 上需要 glibc。
- **mcpplibs.mwrap.libmysqlclient 8.4.6：MySQL C API 的 C++23 模块封装。** `import mcpplibs.mwrap.libmysqlclient;` 给出客户端库头文件的全部声明与宏常量；链接的是 `wellwei.libmysqlclient` 8.4.6，与 `compat.mysql-connector-cpp` 的 JDBC 共用一份客户端。Linux 上需要 glibc。
- **openkal-image 0.8.6：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 以镜像发布的程序收到 Ctrl-C 时，运行器不再向终端写出各任务所在的调用：接管了结束请求的镜像先收到请求，一秒后仍在运行才写出记录；错误流是终端时不写。此前每个任务一行，留在程序已无法收回的进度显示之下（openkal-org/openkal-image#10）。CN 是 mcpp-res/openkal-image 的同一字节（sha256 49fb1a8d…，已读回）。
- **openkal-platform 0.33.9：openkal-windows 0.24.5 与 openkal-llvm-runtime 0.22.3。** 镜像在 Windows 上建立的符号链接不受 259 个字符的限制，向控制台的一次写入不论多长都完整显示；卷下名字的根是该卷及其根目录。平台自身的源码与其余成员同 0.33.8。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 e0501e66…，已读回）。openkal-org/openkal-platform#11。
- **openkal-windows 0.24.5：向控制台的一次写入不论多长都完整显示。** 文本此前以 4096 字节一段转换进 2048 个字符，更长的一段被整体拒绝，带颜色的帮助页因此没有任何输出（openxlings/xlings#794）。CN 是 mcpp-res/openkal-windows 的同一字节（sha256 2032ce98…，已读回）。
- **mcpplibs.tinyhttps 0.3.8：找到 openSUSE 与 SLE 的信任根。** 它们位于 `/etc/ssl/ca-bundle.pem`，此前没有尝试，这些系统上未设 `SSL_CERT_FILE` 时全部 HTTPS 请求失败；新增 `ca_bundle_paths(prefix)` 按顺序列出尝试的文件。CN 是 mcpp-res/tinyhttps 的同一字节（sha256 c4e66b4c…，已读回）。
- **openkal-windows 0.24.4：符号链接的路径不受 259 个字符的限制。** `CreateSymbolicLinkW` 此前收到由系统解析的名字，达到 260 个字符时以「No such file or directory」拒绝；现在以 `\\?\` 前缀给出。含这类链接的归档（`compat.openmp` 的 llvm-project）因此能在较长的目录下解开。CN 是 mcpp-res/openkal-windows 的同一字节（sha256 00112918…，已读回）。
- **mtest 0.11.7（mtest、mcpplibs.mtest.capi / doctest / gtest / manifest）。** 以 Emscripten 的 Asyncify 链接、用例里有等待的程序，失败后以自己的状态结束（此前 `main` 的返回值无人接收，失败也以 0 退出）；`mtest/main` 与各适配器的程序改用 `exit` 结束，自带 `main` 的程序写 `std::exit(mcpplibs::mtest::run(argc, argv));`。CN 镜像是 mcpp-res/mtest 的 v0.11.7 release 资产（与 GitHub 归档同一字节，sha256 a2098a81…）。
- **openkal-platform 0.33.8：openkal-musl 0.31.1 与 openkal-image 0.8.5。** 平台自身的源码不变；其余成员同 0.33.7。CN 是 mcpp-res/openkal-platform 的同一字节（sha256 b462227e…，已读回）。openkal-org/openkal-platform#10。
- **openkal-image 0.8.5：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 按名字启动的程序收到全部参数：运行器的参数表此前是定长的 516 个字，更长的启动被拒绝（GSL 的 libtool 把库的每个目标文件交给 `ar`，在 `ar` 是指向 okrun 的链接的 home 里以状态 127 结束）；现在按实际个数分配（openkal-org/openkal-image#9）。并含 0.8.4：启动记录指名的系统程序，以自己的路径为第一个参数（openkal-org/openkal-image#8）。CN 是 mcpp-res/openkal-image 的同一字节（sha256 a09f42a1…，已读回）。
- **openkal-musl 0.31.1：`statfs` 按名字所在的卷作答。** `statfs`、`statvfs` 与 `std::filesystem::space` 此前以解析该名字的根（通常是 `/`）所在的卷作答：独立卷上的目录（Android 的 `/data`、单独挂载的 `/home`）得到根卷的容量，mcpp 在 Android 应用沙箱里读到 48 MB 可用（实际 13 GB）而拒绝下载工具链。不存在的名字为 `ENOENT`。CN 是 mcpp-res/openkal-musl 的同一字节（sha256 9cb80dc7…，已读回）。openkal-org/openkal-musl#3。
- **mcpplibs.mwrap.sdl3 3.4.18.2：SDL 的构建开关成为包的 feature。** `no-render`、`no-hidapi`、`no-render-accelerated` 各自转发给 `compat.sdl3` 的同名 feature，默认关闭；使用者经封装打开 SDL 的开关，不再在旁边直接写 `compat.sdl3`（一个库一个封装）。模块不变。sdl3-m 的 CI 四行与模板全部通过。CN 镜像是 mcpp-res/mwrap-sdl3 的 3.4.18.2 release 资产（与 GitHub 归档同一字节，sha256 6c070420…，已读回）。mcpplibs/sdl3-m#4。
- **openkal-platform 0.33.5：openkal-windows 0.24.2 与 openkal-image 0.8.3；运行器也存在于 Windows on ARM64。** 版本组的补丁：openkal-windows 0.24.2（导入库按目标机器生成）与 openkal-image 0.8.3（装载器在 Windows 上把指令缓存的维护交给系统的调用）；`runner.hosts` 加入 `windows-aarch64`，其运行器以 `aarch64-windows-gnu` 构建（clang 23 没有 aarch64 COFF 上 LP64 的环境，这一行在 MinGW-w64 base 之上构建，`built-as`）。其余成员不变。平台的 CI 全部通过。CN 镜像是 mcpp-res/openkal-platform 的 0.33.5 release 资产（与 GitHub 归档同一字节，sha256 df1b195b…，已读回）。openkal-org/openkal-platform#6。
- **openkal-image 0.8.3：openkal-ld、openkal-run、openkal-tools、openkal-bind。** Windows on ARM64：okrun、okld、okprof 以 `aarch64-windows-gnu` 在 x86_64 Windows 上交叉构建（MinGW-w64 基础与 openkal-windows 0.24.2），在 Windows 11 Arm 上运行两个 aarch64 镜像后随发版附上。装载器在 Windows 构建中不再自行维护指令缓存：Windows on ARM64 在用户态对 `dc cvau` 报 EXCEPTION_ILLEGAL_INSTRUCTION（0.8.2 的运行器在镜像的第一个段处终止），该维护是系统调用 `FlushInstructionCache`，由 openkal-windows 的 `kal_exec_publish_part` 对所发布的部分完成；其他系统的运行器不变。运行器以 openkal-platform 0.33.4 的版本组构建。一个归档：GitHub 的 tag 归档，CN 是 mcpp-res/openkal-image 的同一字节（sha256 8d754e70…，已读回）。openkal-org/openkal-image#7。
- **mcpp.plugins 0.31.0：`dist-deb` 与 `dist-rpm` 打包库。** `mcpp pack --pkg-format deb|rpm` 对库工程把暂存树交给格式实现，按发行版的库布局安装头文件、库文件、`.pc` 与 `.cps` 元数据和许可证（多架构目录取自暂存树的 leg，rpm 用 `/usr/lib64`），运行期依赖取自包声明的 `deps`；C++ 运行时依赖不带版本（`libstdc++6`、`libstdc++`），glibc 保留下限，`options::depends` 可替换自动条目。程序包不变（`tests/linux-package-consumer` 在 main 与本版上打出的 deb、rpm 逐字节相同）。库包需要 mcpp 2026.12.18.1（mcpp#1097），包的下限仍是 mcpp 2026.10.30.1。CN 镜像是 mcpp-res/mcpp-plugins 的 0.31.0 release 资产（与 GitHub 归档同一字节，sha256 594a3802f15a3eab183e23afa22d7bb28ad25cee2e841f48819961197a4421d4，已读回）。mcpp-community/mcpp-plugins#78。
- **mcpplibs.cmdline 0.7.0：由命令树写出每条命令的说明页。** `agent_skills::install_from_tree(app)` 让不自写说明的程序以命令树回答 `--agent-skill-doc`（用途、调用的命令行、子命令、参数与选项、例子与相关命令），`sheet_from_tree(snapshot(app), key)` 即该页，`check` 照常核对。暂无 CN 镜像（GitHub 的标签归档）。
- **openkal-image 0.8.2：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 源码不变；运行器以 openkal-platform 0.33.4 的版本组构建，其中 openkal-linux 0.28.2 在整文件锁上同时取 `flock`：镜像与为 Linux 构建的程序锁同一个文件时互相排斥，镜像不必重建。一个归档：GitHub 的 tag 归档，CN 是 mcpp-res/openkal-image 的同一字节（sha256 27b0a020…，已读回）。openkal-org/openkal-image#6。
- **openkal-linux 0.28.2：整个文件的锁也取 `flock`。** Linux 的两族文件锁（记录锁与 `flock`）互不排斥；`kal_fs_lock` 此前只取打开文件的记录锁，openkal 的程序与以 `flock` 锁同一文件的程序同时持有它。起点与长度为零的锁先取记录锁、再取 `flock`，两者都由打开的文件描述持有；区间仍只是记录锁。另一个程序持有 `flock` 时交还记录锁并回答 `kal_err_again`。补丁版本，规范不变。openkal 家族的候选消费者（`tests/examples/openkal`）改以 openkal 0.27.1 一族测量：它此前钉 0.26.4，0.27 一族的实现（名字 ^0.27.1）的候选在它之上无法构建（#1035 的 openkal-linux 0.28.1 候选即因此失败）；`tests/kal.cpp` 改用 0.27 的名字（`kal_close`、`kal_props`、`kal_stream_of`、`kal_process_pipe`）。CN 镜像是 mcpp-res/openkal-linux 的 0.28.2 release 资产（与 GitHub 归档同一字节，sha256 1a393169…，已读回）。openkal-org/openkal-linux#5。
- **mcpp.plugins 0.30.1：`deps-cmake` 让 CMake 子项目沿用 mcpp 解析出的 C++ 工具链。** Linux GCC 行把 GCC 载荷的编译器与归档器交给 CMake，在 sysroot 模式下用工具链文件传递 mcpp 的 `--sysroot`/`-B` 前缀，在 payload-first 模式下（新 home，`toolchain_sysroot()` 为空）读取引擎构建契约，取得 `-isysroot`、`-idirafter`、`-B` 与 glibc 链接目录；clang 配依赖图提供的 `gcc.libstdcxx` 时，CMake 子项目读取引擎构建契约，把依赖图的 libstdc++ 头文件排在 C 库头文件之前，并把依赖图的运行时目录加入链接。`deps-vcpkg` 在 GCC 行仍保留自身探测。包的下限仍是 mcpp 2026.10.30.1。CN 镜像是 mcpp-res/mcpp-plugins 的 0.30.1 release 资产（与 GitHub 归档同一字节，sha256 e51dcc0eba496560577a06be4144fb7337bda51c22c09395477c05ec0ed53dfe，已读回）。mcpp-community/mcpp-plugins#81。
- **openkal-platform 0.32.6：openkal 0.26.4 一族。** 版本组的补丁：openkal 0.26.4 与 openkal-linux 0.27.6、openkal-macos 0.24.5、openkal-windows 0.23.6；其余成员不变（读这个位置为清除，仍然符合，条款 8）。平台的 CI 全部通过。选择本版本：`[target.<selector>] platform = "openkal-platform@0.32.6"`。由 `tools/family_release.py index` 写出；CN 镜像是 mcpp-res/openkal-platform 的 0.32.6 release 资产（与 GitHub 归档同一字节，sha256 cdfc5a70…，已读回）。mcpplibs/openkal-platform#49。
- **mcpplibs.os 0.4.13：以交来的流启动程序；在另一线程等待时结束程序。** `spawn_options::in_stream`、`out_stream`、`err_stream` 把本程序持有的流（经通道收到的终端或管道、管道的一端）放在被启动程序的输入、输出与错误上，不论该位置的 `stdio`，归属不变；`process::wait` 分片等待、片间放开，另一线程的 `terminate`、`kill` 不再等到它要求的那个结束。CN 镜像是 mcpp-res/os 的 0.4.13 release 资产（sha256 e762aadc…，已读回）。mcpplibs/os#34（#1029）。
- **mcpplibs.os 0.4.12：交给别的程序的标准流；原样显示写出的内容；保留终端的模式。** `channel::stream::standard(which)`（发送而不交出本程序的标准流）、`terminal::raw_options::pass_output` 与 `raw_mode::passes_output()`（openkal 0.26.4 的 `KAL_TERM_PASS_OUTPUT`，以数值书写，openkal 的范围不变）、`terminal::kept_mode::keep()`。CN 镜像是 mcpp-res/os 的 0.4.12 release 资产（sha256 93eca642…，已读回）。mcpplibs/os#33（#1027）。
- **openkal 0.26.4 一族：openkal 0.26.4、openkal-linux 0.27.6、openkal-macos 0.24.5、openkal-windows 0.23.6。** 终端模式的一个可拒绝位置 `KAL_TERM_PASS_OUTPUT`（写出的内容原样到达显示：单独的换行不被改成回车加换行），中继另一个终端的程序需要它；Linux、macOS 关闭 OPOST，Windows 以 `DISABLE_NEWLINE_AUTO_RETURN`（与虚拟终端处理一起）。补丁版本：较早补丁的实现读为清除，仍然符合。openkal 家族的候选消费者（`tests/examples/openkal`）改以 openkal 0.26.4 测量。CN 镜像是 mcpp-res 下各仓库的同版本 release 资产（已读回：openkal 3955dc89…、openkal-linux c373ee5a…、openkal-macos 53113974…、openkal-windows f4811dfc…）。mcpplibs/openkal#75、openkal-linux#65、openkal-macos#58、openkal-windows#59（#1026、#1028）。
- **mcpplibs.os 0.4.11：携带句柄的通道（`channel`）、终端的前台与无控制终端的启动。** `channel::endpoint::pair()`、`send` / `receive`（字节加通道与流，整条、按序，对端走后 `errc::closed`）、`spawn_options::input_channel` 与 `endpoint::from_input()`，按目录里的名字到达（`listener::listen` / `accept`、`endpoint::connect`）；`spawn_options::foreground` / `no_terminal`、`take_foreground()`、`terminal::foreground(stream)`；`interrupt::token()`；Windows 的命令脚本（`process::script`）；从已删除的目录启动的程序在文件系统的根运行。建立在 openkal 0.26.3 之上：原生构建的下限是 openkal-linux 0.27.5、openkal-macos 0.24.4、openkal-windows 0.23.5；ok 镜像弱导入；依赖以完整标识书写（`mcpplibs.openkal`）。CN 镜像是 mcpp-res/os 的 0.4.11 release 资产（与 GitHub 归档同一字节，sha256 a7a84707…，已读回）。mcpplibs/os#32。
- **openkal-platform 0.32.5：openkal 0.26.3 一族与 openkal-image 0.7.7。** 版本组的补丁：openkal 0.26.3（可选接口 `openkal.channel`，也可按名字到达；单元持有成员；单元持有终端前台；无控制终端的启动）与 openkal-linux 0.27.5、openkal-macos 0.24.4、openkal-windows 0.23.5；运行器、载体与 okld、okprof 为 0.7.7（绑定通道；补丁加进已有接口的操作在实现定义时绑定，否则回答 `kal_err_not_supported`，本组中 0.26.2 的实现 openkal-freebsd 0.2.0、openkal-dos 0.3.0 因此链接）。平台的 CI 全部通过，含上一个补丁（0.32.4）的导出检查——它需要 mcpp 2026.12.12.1 把版本组成员的工具按版本组构建（mcpp-community/mcpp#1075）。mcpp 2026.12.9.1 与 2026.12.12.1 的默认平台仍是 0.32.3；选择本版本：`[target.<selector>] platform = "openkal-platform@0.32.5"`。0.31.0 到 0.32.4 以 mcpp 2026.11.23.1 安装失败（工具在版本组之外以 openkal 0.26.3 构建）；本仓库的 CI 升到 mcpp 2026.12.12.1（#1022）后照常安装，`tests/versions-not-installing.tsv` 里的这几行随之删去。由 `tools/family_release.py index` 写出；CN 镜像是 mcpp-res/openkal-platform 的 0.32.5 release 资产（与 GitHub 归档同一字节，sha256 1b81c92d…，已读回）。mcpplibs/openkal-platform#48。
- **openkal-image 0.7.7：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 补丁加进已有接口的操作（openkal 0.26.3 把 `kal_process_job_foreground` 加进 openkal.process）：实现定义它时绑定，较早补丁的实现（提供该接口而没有它，按条款 8 仍然符合）上回答 `kal_err_not_supported`；名字弱声明（`later.inc`）。0.7.6 把它当作普通名字绑定，在 openkal-freebsd 0.2.0 上的运行器与 openkal-dos 0.3.0 之下的 DOS 载体链接失败（两者都是 0.26.2 的实现）。`examples/later` 调用它，CI 在四台主机上经运行器运行，并在 Linux x86_64、aarch64 上经以 openkal-linux 0.27.4（openkal 0.26.2）构建的运行器运行，回答 `later: answered 7`。一个归档：GitHub 的 tag 归档，CN 是 mcpp-res/openkal-image 的同一字节（sha256 ba1c37b0…，已读回）。mcpplibs/openkal-image#53。
- **openkal-image 0.7.6：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 运行器在实现提供时绑定 `openkal.channel`（openkal 0.26.3），四个等待对端的调用按等待的调用进入；`okld note` 在接口的位置（20）计入 `kal_channel_*`，两个运行器拒绝需要它的镜像时说出它的名字；运行器的默认实现下限是 openkal-linux 0.27.5、openkal-macos 0.24.4、openkal-windows 0.23.5。`examples/channel` 弱导入这些名字，CI 在四台主机与 i386 运行器上经运行器在通道上传一条通道。修正：面向表面名字的完美哈希只取种子的低位（`h % slots` 只依赖低 11 位，一百万个种子里只有 2048 个不同），0.26.3 的表面多了七个名字后找不到无冲突的种子、okrun 构建失败；现在把高位折进槽位（构建脚本与 `okrun_resolve` 相同），表为 4096 槽。openkal-run 0.7.0 到 0.7.5 不在版本组里时会取到 openkal 0.26.3 而构建失败，在 `tests/versions-not-installing.tsv` 里写明（mcpp 把版本组成员的工具按版本组构建之后（mcpp-community/mcpp#1075），在命名它们的 openkal-platform 0.31.x 到 0.32.4 的版本组里照常安装；mcpp 2026.12.9.1 的工具子构建不受版本组约束，这些组的 ok 镜像在没有缓存工具的机器上构建失败，改选 openkal-platform 0.32.5）。一个归档：GitHub 的 tag 归档，CN 是 mcpp-res/openkal-image 的同一字节（sha256 db8f4465…，已读回）。mcpplibs/openkal-image#52。
- **openkal 0.26.3 一族：openkal 0.26.3、openkal-linux 0.27.5、openkal-macos 0.24.4、openkal-windows 0.23.5。** 可选接口 `openkal.channel`（条款 7.22、第 70 条，了结第 9 条）：一对端点，消息带字节与句柄（流、目录、文件、通道），整条收到、按序；一端放在启动程序的标准流位置就到达被启动的程序；也可按目录里的名字到达（第 27 条的会合），没被接受的连接随监听者结束。另有 `KAL_PROCESS_PROP_UNIT_HELD`（单元持有成员）、单元持有终端前台（`KAL_SPAWN_FOREGROUND`、`kal_process_job_foreground`）与无控制终端的启动（`KAL_SPAWN_NO_TERMINAL`）。补丁版本：新增的都可被实现拒绝，0.26.2 的实现照样符合；一致性套件 0.13.0 在三个系统上带 `foreground` 与 `channel` 都成立（Linux 449 项）。各系统的形状：Linux 是 `SOCK_SEQPACKET` 与 `SCM_RIGHTS`；macOS 是本地流 socket 加自己的分帧；Windows 是消息模式管道，句柄从发送者取出，按名字到达是监听者自己的管道。由 openkal-platform 的 `tools/family_release.py index` 写出；CN 镜像是 mcpp-res 下各仓库的同版本 release 资产（与 GitHub 归档同一字节，已读回：openkal 7752ff9b…、openkal-linux 901d6ec4…、openkal-macos 943d4215…、openkal-windows e6e3833a…）。mcpplibs/openkal#74、openkal-linux#64、openkal-macos#57、openkal-windows#58。
- **mtest 0.11.6（mtest、mcpplibs.mtest.capi / doctest / gtest / manifest）。** `mtest gate --group` 把一个组的运行作为一个门禁判定，组的共同理由只说一次；台账可写 `hosts` 与 `tags` 说明证据在哪里，没有这样的运行的组不判定它并写明原因。CN 镜像是 mcpp-res/mtest 的 v0.11.6 release 资产（与 GitHub 归档同一字节，sha256 1993ef81…）。
- **mtest 0.11.5（mtest、mcpplibs.mtest.capi / doctest / gtest / manifest）。** `mtest ci coverage` 只判请求选中的程序（`--program`、`--exclude-program`，程序自己的 tag 对 `--exclude-tag`）。CN 镜像是 mcpp-res/mtest 的 v0.11.5 release 资产（与 GitHub 归档同一字节，sha256 93c94ab3…）。
- **mtest 0.11.4（mtest、mcpplibs.mtest.capi / doctest / gtest / manifest）。** 期望的消息可以是一个可调用对象，只在期望不成立时才调用（`<<` 的右边不论成立与否都会求值）；`current_case_failed()`；doctest 适配器报告 xfail / xpass 与 timeout；协议的变量不进入用例启动的程序。CN 镜像是 mcpp-res/mtest 的 v0.11.4 release 资产（与 GitHub 归档同一字节，sha256 65db3477…）。
- **mcpp.plugins 0.28.0：新成员 rules-python，把 C++23 模块的表面绑定到 Python。** 在 `build.mcpp` 里用一份声明完成，不改模块的源码（没有 Python 头文件、标记宏或可见性属性）。`binding::nanobind` 经 `mcpplibs.mwrap.nanobind` 3.1.0 产出原生 CPython 扩展（写出 `NB_MODULE` 翻译单元，解析 Python SDK，放置 `<module><EXT_SUFFIX>`，可选写 `.pyi`）；`binding::ctypes` 产出 `extern "C"` 胶水与带类型的 `ctypes` 包装，构建期无需 Python 工具链；GCC 16 及以上还可用 `discovery::reflect` 免写导出表。包的下限仍是 mcpp 2026.10.30.1。CN 镜像是 mcpp-res/mcpp-plugins 的 0.28.0 release 资产（与 GitHub 归档同一字节，sha256 747bfb78…）。
- **openkal-image 0.7.5：openkal-ld、openkal-run、openkal-tools、openkal-bind。** 运行器在 Windows 上的默认实现下限是 openkal-windows 0.23.4（`/etc` 按系统的名字服务器、hosts 与受信根写出，mcpplibs/openkal#73）；`examples/names` 像 C 库那样读 `/etc/resolv.conf` 与根证书包，CI 经运行器在四台主机上运行，发布时经每个打包的运行器运行（windows-x86_64：`names: name servers 1, roots /etc/ssl/cert.pem`）。二进制建在 openkal-platform 0.32.4 之上；本组仍是 0.7.4，两个发布互不等待。一个归档：GitHub 的 tag 归档，CN 是 mcpp-res/openkal-image 的同一字节（sha256 07d5934a…，已读回）。
- **openkal-platform 0.32.4：Windows 上的 `/etc`。** 版本组的一个补丁，只有一个成员变化：openkal-windows 0.23.4（预打开目录里有 `/etc`，按系统的名字服务器、hosts 与受信根写出；mcpplibs/openkal#73）。本组在 Windows 上构建的运行器与载体读它，okrun 0.7.5 的二进制建在本组之上；组里 openkal-image 的包仍是 0.7.4。平台的 CI 里 `checks/names` 在四台机器上经 C 库解析 `github.com` 与 `localhost` 并读到根证书包（windows-2022：`names ok: github.com 1, localhost 2, roots /etc/ssl/cert.pem`）。由 `tools/family_release.py index` 写出；CN 镜像是 mcpp-res/openkal-platform 的 0.32.4 release 资产（与 GitHub 归档同一字节，sha256 3ca5145e…，已读回）。
- **openkal-windows 0.23.4：`/etc` 在预打开目录之中。** 在 openkal 之上的 C 库从 `/etc` 下读网络信息（musl 解析器读 `/etc/resolv.conf`、`/etc/hosts`，TLS 库从 `/etc/ssl/cert.pem` 读根证书），Windows 不在那里保存它们：ok 镜像的每个名字都发往 127.0.0.1、也没有可信的根，在 Windows 上连不到任何主机（mcpplibs/openkal#73）。默认的预打开表多了 `/etc`（`%LOCALAPPDATA%\openkal\etc`，用户自己的），按系统状态写出 `resolv.conf`（启用接口的 DNS 服务器，按接口度量排序，至多三个，有 IPv4 时只写 IPv4；`search` 为机器与接口的后缀）、`hosts`（系统的表，未映射 localhost 时补上）、`services` 与 `ssl/cert.pem`（信任用于服务器认证的根，去掉被禁止的）；程序第一次读 `/etc` 下的名字时更新，之后每隔五秒，根证书每天一次；只在内容变化时整体替换，系统的表读不了时保留原副本。规范不变。CN 镜像是 mcpp-res/openkal-windows 的 0.23.4 release 资产（与 GitHub 归档同一字节，sha256 5f08e034…，已读回）。openkal 测试项目把规范定在 0.26.2：本家族自 openkal-linux 0.27.4、openkal-macos 0.24.3、openkal-windows 0.23.3 起提供 openkal.secret、要求 ^0.26.2，在 0.26.0 上候选找不到 `secret.h`；规范的候选仍以自己的版本替换它。
- **mcpplibs.os 0.4.10：系统替用户保管的秘密（`keyring`）。** 新模块 `mcpplibs.os.keyring`：`keyring::available()` 是系统替用户保管凭据的存储（macOS 的钥匙串、Windows 的 Credential Manager、Linux 会话的 Secret Service），或没有的原因：`not_found`（此会话没有）、`again`（要人先解锁）、`permission`、`not_supported`（Emscripten，或运行器不绑定 openkal.secret 的 ok 镜像）。`put`、`get`、`length`、`remove` 以 service 与 account 命名秘密；`get` 返回只移动不复制、析构时覆写的 `secret`；任何操作都不等人。建立在 openkal 0.26.2 的 `openkal.secret` 之上：原生构建的下限升到 openkal-linux 0.27.4、openkal-macos 0.24.3、openkal-windows 0.23.3；ok 镜像弱导入，在没有它的运行器上照常运行。来自 Sunrisepeak/gitany#26。CN 镜像是 mcpp-res/os 的 0.4.10 release 资产（与 GitHub 归档同一字节，sha256 49beb761…）。

- **openkal-platform 0.32.3：openkal-musl 0.30.6。** 版本组的补丁，只换一个成员：C 库为 openkal-musl 0.30.6，hosted 安排在 macOS 上构建的程序不导出任何名字。在 0.32.2 上，openkal-macos 为问钥匙串是否锁住而载入的 Security.framework 在自己的线程上经程序的弱定义 `operator new` 分配，程序结束于 C 库的 `__okm_get_tp`；以 0.32.2 构建的 okrun 0.7.4 macOS 二进制同样导出它，因此以本版本组重新构建。平台的 CI：macOS 的 hosted 检查断言程序导出 0 个名字。CN 镜像是 mcpp-res/openkal-platform 的 0.32.3 release 资产（与 GitHub 归档同一字节，sha256 7d84f51a…）。

- **openkal-musl 0.30.6：macOS 上的程序不导出任何名字。** 加载器按名字跨映像合并弱定义，hosted 程序自带的 C++ `operator new` 成了系统框架调用的那一个：openkal-macos 为 `openkal.secret` 载入 Security.framework，框架在 dispatch 工作线程上经它分配，进入本库的 `malloc`，而本库从未启动那个线程，程序结束于 `__okm_get_tp`（mcpplibs.os 的 hosted 测试，aarch64-macos，lldb 取得调用栈）。macOS 的链接行加 `-no_exported_symbols`；CI 检查 macOS 上构建的程序导出 0 个名字。CN 镜像是 mcpp-res/openkal-musl 的 0.30.6 release 资产（与 GitHub 归档同一字节，sha256 95034290…）。

- **openkal-platform 0.32.2：openkal 0.26.2 家族、openkal-image 0.7.4、openkal-musl 0.30.5。** 版本组改为 openkal 0.26.2 与 openkal-linux 0.27.4、openkal-macos 0.24.3、openkal-windows 0.23.3（`openkal.secret`：环境替用户保管的秘密），运行器、okld、okprof 为 0.7.4（绑定 `openkal.secret`），C 库为 openkal-musl 0.30.5（程序得到启动时的全部参数与变量）。平台的 CI：i686 与 riscv64 行的一致性套件加 `secret`（私有会话总线与临时 gnome-keyring），hosted 程序以一千个参数启动；family-release 改为真正用最新的 mcpp 比较上一个补丁的导出符号（musl 增 1、减 0）。CN 镜像是 mcpp-res/openkal-platform 的 0.32.2 release 资产（与 GitHub 归档同一字节，sha256 c6e38981…）。

- **openkal-musl 0.30.5：程序得到启动时的全部参数与变量。** argv 与 environ 原是 256 与 512 项的定长数组，参数或变量更多的程序只拿到前 255 个参数、前 511 个变量，且没有任何提示（openkal 0.26 第 7.6 条：启动只受系统限制）。经 mcpplibs.os 的 hosted 检查发现（平台 0.31.0–0.32.1，2004 个参数只到 255 个）。现按个数分配，内存不足时以原因结束；`examples/vectors` 在每一行与四个宿主的 ok 镜像上以一千个参数与变量验证。CN 镜像是 mcpp-res/openkal-musl 的 0.30.5 release 资产（与 GitHub 归档同一字节，sha256 b23aace9…）。

- **openkal-image 0.7.4：openkal-ld、openkal-run、openkal-tools、openkal-bind。** okrun 在实现提供 `openkal.secret`（openkal 0.26.2）时绑定它的五个名字，其中会等存储服务的四个按"会等待的调用"进入，请求结束时能点名；okld 把 `kal_secret_*` 记在第 19 位。运行器的默认实现下限是 openkal-linux 0.27.4、openkal-macos 0.24.3、openkal-windows 0.23.3。弱导入这些名字的镜像在旧的运行器上照常运行（名字为零）。来自 Sunrisepeak/gitany#26。CN 镜像是 mcpp-res/openkal-image 的 0.7.4 release 资产（与 GitHub 归档同一字节，sha256 3a3e4e30…）。
- **每个列出的版本都能装：构建插件从 `[build-dependencies]` 取。** `tests/install_every_version.py` 以 `[dependencies]` 探测每个版本，构建插件（模块 import mcpp.core，只存在于构建程序中，如 openkal-bind）在那里被 mcpp 拒绝（"is a build plugin"），于是 openkal-bind 的每个版本都报"装不上"。mcpp 这样回答时，改从探测工程的 `[build-dependencies]` 再取一次，与使用它的工程的写法相同；openkal-bind 0.1.2–0.7.4 全部通过（本地以 CI 固定的 mcpp 2026.11.23.1 验证）。

- **openkal 0.26.2 家族：openkal 0.26.2、openkal-linux 0.27.4、openkal-macos 0.24.3、openkal-windows 0.23.3。** 新的可选接口 `openkal.secret`：环境替程序所运行的用户保管的秘密（Linux 的 Secret Service、macOS 的钥匙串、Windows 的 Credential Manager），以 (service, account) 两部分命名；`open` 回答有没有存储，任何操作都不等人（要人时报 `kal_err_again`），每个实现至少保管任意字节的 1024 字节。补丁版本：0.26.1 的实现原样符合 0.26.2，家族的 `^0.26.0` 不变。openkal-macos 经 `/usr/bin/security` 操作条目（条目不绑定某一次构建的程序），先以 Security.framework 只读地问默认钥匙串是否解锁；秘密不上命令行。来自 Sunrisepeak/gitany#26。CN 镜像是 mcpp-res/<仓库> 的 release 资产（与 GitHub 归档同一字节，逐一读回核对 sha256）。

- **mcpplibs.os 0.4.9.** 新模块 `mcpplibs.os.locale`：`locale::region()` 是用户语言环境的地区（ISO 3166-1 两个大写字母，取 `LC_ALL`、`LC_MESSAGES`、`LANG` 中第一个写明地区的值，Windows 先取用户的地理位置），`locale::time_zone()` 是系统的时区（POSIX 上为 IANA 名，取 `TZ`，否则 `/etc/localtime` 指向的 zoneinfo 文件，再否则 `/etc/timezone`；Windows 上为时区的键名）；都不联网、不启动进程。mcpp 2026.12.4.1 以它选择新 home 的下载镜像。CN 镜像是 mcpp-res/os 的 0.4.9 release 资产（与 GitHub 归档同一字节，sha256 6726743a…）。
- **mcpplibs.cmdline 0.0.7.** 帮助把子命令分组、按名排序，并在列表之后给出结语：`app.group(s)` 声明子命令所在的组，
  `app.help_options({ .order = alphabetical, .ungrouped = "..." })` 让组内与其余命令按名排列并给其余命令一个标题，`app.help_epilogue(s)`
  在子命令之后打印。`print_help`、`snapshot(app)` 与“缺少子命令”的提示读同一份列表，程序的帮助、补全与提示一致；什么都不声明时
  帮助与 0.0.6 逐字节相同，解析不变。CN 镜像是 mcpp-res/cmdline 的 0.0.7 release 资产（与 GitHub 归档同一字节，sha256 2e998d70…）。
- **compat.harfbuzz 14.3.0 的两个开关：`no-unused-api` 与 `no-aat-vertical`（修订 3）。** 与 `no-freetype` 同一种写法：mcpp 给本包的单元定义 `MCPP_FEATURE_NO_UNUSED_API`、`MCPP_FEATURE_NO_AAT_VERTICAL`，生成的 `config.h` 据此定义 HarfBuzz 自己的 `HB_NO_*`。`no-unused-api` 去掉只画字的程序不会调用的 API（缓冲区的序列化、校验与消息，MATH 与 meta 表，整形器不用的布局 API，字形名，样式查询），整形与绘制不变；`no-aat-vertical` 再去掉 Apple 的 AAT 整形（morx、kerx、trak）与竖排，给字体带 OpenType 布局、只横排的程序。默认都关，构建与以前相同。实测（emsdk 6.0.9，`-Oz`，只链接一个整形器调用的 57 个 `hb_*` 函数的程序）：wasm 556,891 → 531,727 B（gzip 218,946 → 208,442），两个都开 461,992 B（gzip 187,747）。
- **mcpplibs.cmdline 0.0.6.** 命令补全内建：`app.completion()` 一次调用开启，程序以自己的命令树回答（`__complete`），bash、zsh、
  fish、PowerShell 的适配脚本只向程序询问；选项与参数可陈述可选值、文件或目录提示与候选回调，命令可隐藏。测试成员移到 0.0.6，
  并检验补全与可选值的校验。CN 镜像是 mcpp-res/cmdline 的 0.0.6 release 资产（与 GitHub 归档同一字节，sha256 24716d49…）。
- **mcpp.plugins 0.27.0：新成员 rules-qml（QML 应用），rules-qt 增加 `moc_json`、`moc_includes`、`i18n.extensions`、`compile_ex`（默认关闭，既有工程的指令不变）。** rules-qml 为每个 QML 模块声明 `qt_add_qml_module` 的动作链（moc --output-json、qmltyperegistrar、qmlcachegen、rcc、qsb、qmllint），把程序 import 的 Qt QML 模块放到程序旁并写 `qt.conf`；带上插件库的 `mcpp pack` 需要 mcpp 2026.11.23.1（mcpp#1011），包的下限仍是 2026.10.30.1。CN 镜像是 mcpp-res/mcpp-plugins 的 0.27.0 release 资产（与 GitHub 归档同一字节，sha256 一致）。
- **compat.slint 依赖 compat.glx-runtime（Linux），声明 GLX 的能力：修复 NVIDIA 桌面上真窗口 abort。** compat.slint 依赖 libglvnd（GL 分发器），却没有依赖任何 GL 厂商的提供者；`compat.glfw`（经 compat.glx-runtime）、compat.libgbm、godot 等都依赖 `xim:graphics`（mesa、nvidia-gl-host-link、glvnd 的 glx-vendor 布线），Slint 没有。NVIDIA 的 X 服务器要求 GLX 厂商是 NVIDIA，glvnd 找不到 `libGLX_nvidia.so.0`，`glXChooseFBConfig` 返回 0 个配置，glutin 报 “argument does not name a valid config”，femtovg 没有回退，程序 abort；无头与软件渲染不受影响。现在 Linux 上 compat.slint 依赖 `compat.glx-runtime` 2026.09.11（与 compat.glfw 同写法），`runtime.capabilities` 补 `x11.display`、`opengl.glx.driver`，`dlopen_libs` 补 `libGLX.so.0`。在 NVIDIA 580.178.04、X11 的真机上，项目只加这一个依赖时 `mcpp run` 即可运行。原有的 `display`、`opengl.egl.driver` 暂时保留（没有任何包提供它们，Wayland 上的 EGL 路径没有提供者，也未验证）。
- **新 lint：声明的能力必须有它依赖的包提供（`tests/check_capability_providers.lua`，警告，`--strict` 才失败）。** 索引里 14 个能力名中，当时只有 compat.slint 的 `display` 与 `opengl.egl.driver` 没有任何包提供；lint 同时报告 compat.sdl2 声明了 `x11.display` 却不依赖提供它的 compat.glx-runtime（未处理，需要在真机上确认 SDL2 的路径）。接入 `validate.yml`，测试在 `tests/test_check_capability_providers.py`。方案与证据见 `.agents/docs/2026-11-22-host-driver-link-and-display-path-plan.md`。
- **官方的 mcpp.plugins 与 mcpp.platforms 搬进 `pkgs/mcpp/`**（纯重命名，文件名不变，已发布的行字节不变；构建插件规范 docs/build-plugins.md 的布局）。成员选择按身份匹配，搬迁前后选出的成员集合一致（`tests/select_members.py`）；客户端按描述符声明的身份扫描 `pkgs` 的子目录，与 `pkgs/mwrap/` 相同。
- **构建插件的命名与布局规范（docs/build-plugins.md）与第一个新形态的包 mcpplibs.mplugin.slint 1.19.0。** 构建插件的 id 是 `<owner>.mplugin.<name>`，模块名与 C++ 命名空间就是这个 id（`mcpplibs.mplugin.slint`、`mcpplibs::mplugin::slint`），`mcpp.*` 保留给官方；`mplugin` 是种类段，如同封装包的 `mwrap`，所以引擎不被遮蔽，规则代码直接写 `mcpp::…`，在 CI 固定的 mcpp（2026.11.18.1）上实测零警告。描述符放在新目录 `pkgs/mcpp/`（完整 id 作文件名；目录是 mcpp 自己加载的包，身份仍以描述符声明为准）。新增 lint：`tests/check_mplugin_layout.lua`（`<owner>.mplugin` ↔ `pkgs/mcpp/`，owner 与 name 是标识符）；`check_reserved_namespace.lua` 另拒绝 owner 为 `mcpp`、保留名、`platforms` 与种类段（`tests/test_check_mplugin.py`）。`mcpplibs.mplugin.slint@1.19.0` 的归档是 slint-m 的 `mwrap-1.19.0.3`（同一字节、GLOBAL 与 CN），规则版本与封装包修订脱钩；`mcpplibs.mwrap.slint@1.19.0.3` 把规则 reexport，使用方仍只依赖封装包。成员 tests/mwrap/slint-rule 只测 build.mcpp 对该描述符的解析与规则运行（构建包与库包分开测）。设计与实施计划见 `.agents/docs/2026-11-21-mcpp-build-plugin-naming-plan.md`。
- **mcpplibs.slintgen 冻结：** 被 mcpplibs.mplugin.slint 取代；1.19.0.1 与 1.19.0.2 的行与归档保持原样、仍可使用，不再有新版本，描述写明 FROZEN。写了老 id 的工程改依赖名即可迁移；只依赖封装包的工程不受影响。
- **compat.slint 声明它以 `dlopen` 加载的库。** libslint_cpp 的 winit 与 femtovg 后端加载的 X11、xcb、Xcursor、Xi、Xrender、
  xkbcommon、Wayland、EGL 与 GL 的 soname 记为运行期的必需（`runtime.dlopen_libs`），能力为 `display` 与 `opengl.egl.driver`；
  mcpp 按发起加载的对象判定它们可达。声明宿主能力的程序不能以 `--mode self-contained` 打包；已安装模板的部署检查在 mcpp
  按此拒绝时改用 `--mode vendored`（tests/mwrap/check_installed_template.py）。
- **第四段的两种含义写入封装说明**（docs/mwrap.md）：上游的四段版本与封装修订；命令行的 `@<版本>` 按书写的前缀选择，`@=` 指名一个键。
- **mtest 0.11.3（mcpplibs.mtest、.manifest、.gtest、.capi、.doctest）。** `mtest gate` 只在运行全部用例的集合（`full`、`release`、
  声明了 `all` 的集合）中判定账本；其他集合的门禁判定失败与预算，并注明没有判定账本。库只改变它陈述的版本。成员
  tests/examples/mtest-doctest 移到 0.11.3。
- **mtest 0.11.2（mcpplibs.mtest、.manifest、.gtest、.capi、.doctest）。** 只作为选中用例的作用域运行的用例，其函数体中的
  `step`、`exercise`、`artifact`、`metric` 与 `fixture` 事件不指名用例；运行器不再把它记为没有结束的用例。成员
  tests/examples/mtest-doctest 移到 0.11.2。
- **mtest 0.11.1（mcpplibs.mtest、.manifest、.gtest、.capi、.doctest）。** `time_left()` 给出用例余下的时间（其自身与外层作用域的
  `timeout` 中最早结束者）；`e2e::run` 让一条命令在此之内结束，扣除结束命令所需与留给用例报告的时间。成员 tests/examples/mtest-doctest
  移到 0.11.1。
- **mcpplibs.cmdline 0.0.5.** `snapshot(const App&)` 是导出的函数，与 docs/api.md 所述一致：程序由解析它所用的定义列出自身的
  命令与选项（mcpp 的 `mcpp emit surface`）。测试成员移到 0.0.5，并检验这一项。
- **mtest 0.11.0（mcpplibs.mtest、.manifest、.gtest、.capi）与新包 mcpplibs.mtest.doctest。** 协议的 `step` 与 `exercise` 事件（P5.6）；
  用例结束时检查它启动的进程与诊断行；机器的一份预算（O11）与抖动（O12）；运行记录机器的类别；`[budget]` 与 `[ledger.*]`
  由门禁判定；GCC 上一个文件的首个用例与期望由 689 ms 降为 265 ms。`mcpplibs.mtest.doctest` 是 doctest 的协议适配器（1 级），
  doctest 的实现与入口在包中编译一次，测试文件只包含头文件（mcpp-community/mtest#26）。成员 tests/examples/mtest-doctest。
- **mcpplibs.mwrap.slint 1.19.0.2 与 mcpplibs.slintgen 1.19.0.2：规则的三个名字合为一个名字的三种拼写，使用方只依赖封装包。** 包 `mcpplibs.slintgen`、模块 `mcpp.mcpplibs.slintgen`、命名空间 `mcpp::mcpplibs::slintgen`（与 mcpplibs.openkal-bind 同形，SPEC-007 R9.6）；规则不再带 feature，`.slint` 文件是 `options::sources`，封装包 reexport 规则与 SDK，工程的 `mcpp.toml` 只需 `mcpplibs.mwrap.slint`，不需要 `[build-dependencies]`，`[build] sources` 里也不再列 `.slint`。1.19.0.1（模块 `slint.mcpp.plugins` 加 `features = ["slint"]`）保持已发布的字节。
- **mcpplibs.mwrap.slint 1.19.0.1：slint-m，Slint 作为 C++23 模块；mcpplibs.slintgen 1.19.0.1：构建规则，模块 `slint.mcpp.plugins`。** 模块 `mcpplibs.mwrap.slint`（slint、slint::language）、`.interpreter`、`.platform`（仅 Clang；GCC 16 在包着 `slint-platform.h` 的模块上 ICE，故以文本 `#include` 提供）与 `.macros`（13 个 `SLINT_FEATURE_*` 常量），导出面由 SDK 头文件的 AST 生成并审计；链接 compat.slint 1.19.0。规则包 slintgen（同一归档的 `rules/`，与 grpcgen 同形）为每个 `.slint` 文件运行 `slint-compiler`（上游 `slint_target_sources` 的选项、每个输入一条带 depfile 的 action），设置 `module` 后每个文件还生成一个模块单元（`import app.ui;`）；工程在 `[build-dependencies]` 写 `features = ["slint"]` 以认领 `.slint`。模块以库名命名而不用 `mcpp.plugins.*`（R9.6 把它留给 mcpp 命名空间，索引不收录此类包）；1.19.0 已打标签与镜像但未收录，改名以修订号 1.19.0.1 发布。成员 tests/mwrap/slint-ui；默认模板 `hello`（无头时用软件渲染器）。Linux x86_64、macOS arm64、Windows x86_64（compat.slint 的载荷暂无 Linux aarch64）。
- **compat.slint 1.19.0：Slint 的 C++ SDK（`libslint_cpp`、头文件 `slint/`、`slint-compiler`），上游 CMake 的桌面默认功能集（GPL-3.0-only / Royalty-free-2.0 / Software-3.0 三选一）。** 载荷是生态里的 `xim:slint`（xlings-res/slint，GitHub 与 GitCode 逐字节相同；Linux x86_64、macOS arm64、Windows x86_64），由发布 tag 经 cargo 按默认功能集构建：Linux 上 `libslint_cpp` 只 NEEDED fontconfig 与 C 运行时（X11、Wayland、GL 均 dlopen）。描述符把载荷的 include、lib（Windows 为 bin 的 DLL）与 `slint-compiler` 放进包的目录，`SLINT_FEATURE_*` 由 `<slint.h>` 的默认功能集定义。成员 tests/examples/slint：SharedString、VectorModel、Color，解释器编译一段源码并在无头平台上驱动组件。Linux aarch64 暂缺：`xim:fontconfig` 尚无 aarch64 载荷。
- **mcpplibs.mwrap.wuffs 0.3.6：wuffs-m（Wuffs 的 C++23 模块），基于 compat.wuffs 0.3.6。** 每个上游包一个模块（`.base`、`.png`、`.gif`、`.json`、`.gzip` 等 16 个）、`.aux`（`wuffs_aux`）与 `.macros`；由 clang AST 生成并审计：429 个全局名导出，315 个 `static inline` 函数在 `mcpplibs::mwrap::wuffs` 中同名同签名适配，296 个宏常量与 34 个函数名宏映射，11 个附原因列出。上游 `convert-to-nia` 的模块移植版与上游程序在 `test/data` 的 246 个文件上逐字节一致，82/82 个 NIA 校验和一致。成员 tests/mwrap/wuffs-decode；validate.yml 以真实归档做已安装模板与部署通知检查。CN：mcpp-res/mwrap-wuffs。
- **compat.wuffs 0.3.6：Google 的 Wuffs，面向不可信文件格式的内存安全解码器（Apache-2.0）。** 上游只发布单文件 `release/c/wuffs-v0.3.c`：本包取 tag 归档，以一个生成的翻译单元在 `WUFFS_IMPLEMENTATION` 下按 C++ 编译，C API（`extern "C"`）与只在 C++ 下定义的 `wuffs_aux`（DecodeImage、DecodeJson、DecodeCbor）都在同一个库里；使用者按上游写法 `#include <wuffs-v0.3.c>`。成员 tests/examples/wuffs：版本串、gzip 经 C API、CRC-32 与 Adler-32 的标准校验值、PNG 经 DecodeImage 逐像素、截断 PNG 被拒绝、JSON 遍历。0.4 线上游仍为 alpha。
- **openkal-platform 0.31.2：版本组的补丁，一个成员。** openkal-image 0.7.2（载体 openkal-run、工具 okld/okrun/okprof 与构建依赖
  openkal-tools）：程序的副本按副本自己结束它的方式结束，映像以 fork 加 exec 启动的程序不再停在副本的 `kal_exit` 中
  （mcpplibs/openkal-image#44、#45）。其余成员不变；平台的引擎下界仍为 mcpp 2026.11.17.1。
- **openkal-image 0.7.2（openkal-ld、openkal-run、openkal-tools、openkal-bind）。** 程序的副本按副本自己结束它的方式结束：库以在地址空间
  副本中启动上下文（openkal.space）组成 `fork`，副本持有运行器的内存而不持有运行器等待结束请求的任务；0.7.1 下副本的 `kal_exit`
  等待该任务返回而不终止，映像以 fork 加 exec 启动的程序不结束。运行器比较它所在的程序与其任务所属的程序（`kal_process_info`、
  `KAL_PINFO_ID`）：在副本中不等待该任务，结束请求属于副本自己（mcpplibs/openkal-image#44、#45）。依赖与 0.7.1 相同（openkal 0.26 一族）。
- **openkal-platform 0.31.1：版本组的补丁，两个成员。** openkal-image 0.7.1（载体 openkal-run、工具 okld/okrun/okprof 与构建依赖
  openkal-tools）：映像启动的映像文件经运行器的加载器进入，映像名为绝对路径；运行器在映像载入后接管结束请求，程序按映像结束它的
  方式结束（mcpplibs/openkal-image#42、#43）。openkal-macos 0.24.1：由程序首个上下文之外的上下文处理的结束请求仍以请求结束程序
  （#849）。其余成员不变；平台的引擎下界仍为 mcpp 2026.11.17.1。mcpp 2026.11.19.1 下指名 0.31.0 的工程仍取 openkal-macos 0.24.0
  （mcpp-community/mcpp#956）。
- **openkal-image 0.7.1（openkal-ld、openkal-run、openkal-tools、openkal-bind）。** 映像启动的映像文件或 okb 经运行器指名的加载器进入，
  而非交给系统：受运行器的签名要求约束，观察到启动者给出的参数向量；不能发生的启动按原因拒绝（`kal_err_not_program`、
  `kal_err_permission`），映像名（`kal_env_image`）为绝对路径（mcpplibs/openkal-image#42）；0.7.0 下映像启动映像文件在 Linux 上
  以 SIGSEGV 结束。运行器在映像载入后才接管结束请求，等待请求的任务在程序结束前返回，程序按映像结束它的方式结束：GDB 15
  继续到结束时不再停在 "Couldn't get registers: No such process"（mcpplibs/openkal-image#43）。依赖与 0.7.0 相同（openkal 0.26 一族）。
- **openkal-macos 0.24.1。** 由程序首个上下文之外的上下文处理的结束请求，仍以请求结束程序：`kal_process_end_as_requested`
  向程序重发信号后，在以 128 加信号号退出之前等待至多 0.1 s 的投递，与 openkal-linux 相同。内核把发给程序的信号交给第一个
  未屏蔽它的上下文，而非调用者；0.24.0 从另一上下文调用时退出先到，起动者看到 143 而非 SIGTERM（okrun 0.7.0 的 runner
  任务即如此）。该包测试由第二个上下文处理请求的二十个副本：0.24.0 的实现上 9 个以 SIGTERM 结束，0.24.1 上 20 个
  （mcpplibs/openkal-macos#52、#54）。该条目在 mcpp 2026.11.19.1 发布后列出：此后对版本组成员的范围请求取组的版本
  （mcpp-community/mcpp#956），openkal-platform 0.31.0 的 macOS 行仍取 0.24.0；mcpp 2026.11.18.1 下 mcpplibs.os 的范围
  取最新版本，平台的版本组拒绝构建，故首次列出后撤下（#847）。
- **mcpplibs.mwrap.openssl 3.5.9、mcpplibs.mwrap.abseil 20250512.1、mcpplibs.mwrap.protobuf 35.1、mcpplibs.protogen 35.1（新包），
  mcpplibs.mwrap.grpc 1.83.0.1。** 三个新的 mwrap 封装，都是 compat 之上的薄封装，版本与上游一致：
  openssl-m（OpenSSL 3.5 LTS：头文件的全部声明以 `using` 导出，334 个 `static ossl_inline` 函数重新声明，11632 个常量与 510 个
  调用宏映射到 `mcpplibs::mwrap::openssl::macros`，其余宏由 `<mwrap/openssl/macros.hpp>` 提供；导出面记录在 `src/surface.tsv`，
  由包的 build.mcpp 在构建时生成模块单元；Linux x86_64、Linux aarch64（LLVM）、macOS、Windows），abseil-m（Abseil LTS
  20250512.1，按上游功能分组的子模块；Linux、macOS、Windows、Web），protobuf-m（Protocol Buffers 35.1：消息、描述符、反射、
  知名类型、JSON 与文本格式、运行时解析 .proto；特性 `gzip`、`upb`、`codegen`；Linux、macOS、Windows、Web，`codegen` 仅
  Linux 与 macOS）。protogen 是 protobuf-m 发布包中的 `rules/` 包：可 import 的 protoc 构建规则，每个 .proto 一条构建边，
  `codegen` 特性转发它。grpc 1.83.0.1 是封装修订：改用 compat.openssl 3.5.9，与 openssl-m 同一 OpenSSL；gRPC 源码、模块与
  API 不变，grpcgen 与 grpc-plugin 不变。四者共用 compat.abseil 20250512.1、compat.protobuf 35.1 与 compat.openssl 3.5.9，
  同一程序只链接一份；成员 `grpc-protobuf-stack` 在一个翻译单元中 import 四者并核对 `absl::Status` 同一、OpenSSL 为 3.5.9。
  GCC 16 下同时 import protobuf 与 Abseil 时，import Abseil 的分组模块而非根模块（根模块带入 `abseil.log`，GCC 随后读取模块失败），
  且不在命名空间作用域对 protobuf 调用取 decltype（GCC 报告 descriptor.h 成员 "conflicting type for imported declaration"）；
  Clang 两种写法都接受。GitHub 与 GitCode（mcpp-res/mwrap-openssl、mwrap-abseil、mwrap-protobuf、mwrap-grpc）字节一致。
- **compat.openssl 3.5.9（3.5 LTS）。** 三个平台新增 3.5.9，3.5.1 保留；compat.curl、compat.httplib、compat.websocket、
  compat.jwt-cpp、chriskohlhoff.asio 改用 3.5.9，compat.mysql-connector-cpp 26.7.0 以修订 1 改用 3.5.9。仍固定 3.5.1 的已发布
  清单（如 yizhinailong.mcr 0.1.5）与它们同图时版本不可调和：在工作区根的 `[workspace.dependencies]` 写
  `compat.openssl = { version = "3.5.9", override = true }` 选定一份（本仓库根 mcpp.toml 即如此）。
- **mwrap 规范。** 上游库名取库本身的名字，不含仅区分语言的仓库后缀（abseil-cpp → abseil-m）；同一翻译单元中 `#include`
  在 `import` 之前；以 Clang 审计导出面；手工无法维护的导出面以记录提交、由 build.mcpp 生成（docs/mwrap.md）。
  `tests/mwrap/check_installed_template.py` 新增 `--template`，以覆盖非默认模板。
- **mcpplibs.os 0.4.8。** `fs::stamp_of(node, false)` 不跟随链接，给出链接自身的大小与修改时间（openkal 的 `KAL_FS_NO_RESOLVE`），悬空的链接也有它自己的时间戳；缺省不变。mcpp 以它读取 xlings 存储的根的最后使用时间。GitHub 与 GitCode（mcpp-res/os）字节一致。
- **mcpplibs.os 0.4.7。** `machine::processor_model()` 给出系统所称的处理器型号（Linux 的 `/proc/cpuinfo`，内核不给出型号时为实现者与部件号；macOS 的 `machdep.cpu.brand_string`；Windows 注册表的 `ProcessorNameString`；映像与 wasm 模块无回答）：同一标签的托管 runner 是处理器速度相差至多 1.6 倍的几种机器，跨机器比较的测量按它区分。`stdio::capture::take()` 分段取出被捕获的输出而不结束捕获；捕获不再刷新 openkal 的流（对文件即 `fsync`），在保留每个用例输出的运行器下 510 个用例的程序由 1.05 s 降为 0.03 s。GitHub 与 GitCode（mcpp-res/os）字节一致。
- **mcpplibs.os 0.4.6。** 新增 `mcpplibs.os.text`：把被启动程序写出的文本按其编码解码为 UTF-8。编码为 `utf8`，或 `console`（Windows 控制台程序的约定：写入管道或文件时用所附着控制台的输出代码页，没有控制台时用系统的 ANSI 代码页；以 cl.exe 与 link.exe 测得，mcpp-community/mcpp#970）。`valid_utf8` 把不是 UTF-8 的序列按最大子部分替换为 U+FFFD。`windows::console_text_code_page` 与 `windows::utf8_from_code_page` 是其下的两项事实。openkal 的范围不变。
- **openkal-platform 0.31.0：openkal 0.26 一族。** 平台的各层、载体、工具与各行使用 openkal 0.26.0 及其各实现（openkal-linux 0.27.0、openkal-macos 0.24.0、openkal-windows 0.23.0、openkal-freebsd 0.2.0、openkal-uefi 0.12.0、openkal-dos 与 openkal-dos-tools 0.2.0、openkal-svr4 0.3.0）、openkal-musl 0.30.0、openkal-llvm-runtime 0.21.0 与 openkal-image 0.7.0。System V 一行可以启动其他程序：openkal-svr4 0.3.0 声明 `openkal.process` 与 `openkal.space`，运行器为 ibcs-us 4.3-2。构建程序链接 mcpp.plugins 0.26.1（mcpplibs.os 0.4.5 接受 openkal 0.26）；平台的引擎下界仍为 mcpp 2026.11.17.1。
- **mcpp.platforms 0.2.1。** `aarch64-netbsd` 与 `aarch64-openbsd` 两行获得运行器（此前只构建）：dirun 0.8.0 在
  qemu-system-aarch64 的 `virt` 机器中、以 xim `ovmf` 的 AArch64 EDK II 固件启动 xim 的 `aarch64-netbsd-disk-image@10.2`
  （NetBSD 10.2 的 arm64 live 映像，已首次启动一次）与 `aarch64-openbsd-disk-image@8.0`（由发行版 arm64 介质自动安装，
  Cortex-A72），在 x86_64 主机上由 QEMU 翻译运行。各行不变；该包 CI 在两行上运行检查程序（`import std`、异常、参数、状态 7）。

- **mcpp.plugins 0.26.1。** `plugins-core` 与 `plugins-progress` 经 mcpplibs.os 0.4.5 访问系统，它接受 openkal 0.24 至 0.26，
  openkal 为 0.26 的图（openkal-platform 0.31）因此可以包含插件；0.4.4 只接受 0.24 与 0.25，openkal-platform 0.31 的构建程序
  因版本不可调和被拒。成员不变，包的引擎下界仍为 mcpp 2026.10.30.1。
- **openkal-svr4 0.3.0。** 声明 `openkal.process` 与 `openkal.space`：程序可启动、等待、终止另一程序并为其提供流、空设备或
  通道（管道），并在其地址空间的副本中启动上下文（`kal_space_start`，基于 `fork`），C 库在其上组合出 `fork`；因此为该行构建的
  shell 或命令解释器可以启动外部命令。规范测试套件（openkal 0.26.0，特性 `env,time,fs,terminal,process,space`）在 System V 内核
  （AT&T UNIX System V/386 Release 4.0 Version 3.0，QEMU，xim 的 `svr4-disk-image`，仅技术验证）上 168 项成立、0 项不成立，
  在 ibcs-us 4.3-2 的三种接口下各 157 项成立、0 项不成立；两者都由该包的 CI 运行。
- **openkal-image 0.7.0（openkal-ld、openkal-run、openkal-tools、openkal-bind）、openkal-musl 0.30.0、openkal-llvm-runtime 0.21.0：
  openkal 0.26 一族的级联。** okrun 在程序被请求结束时写出映像中每个任务正在等待的 openkal 调用，再按请求结束程序
  （mcpplibs/openkal-image#41）。openkal-musl 依赖 openkal ^0.26.0 与各实现、openkal-ld ^0.7.0，并删除启动的 512 项界限：
  启动只受环境约束，环境因大小拒绝的启动报告 `E2BIG`（此前为 `ENOSPC`，mcpp-community/mcpp#958，mcpplibs/openkal-musl#101）。
  openkal-llvm-runtime 依赖 openkal-musl ^0.30.0（mcpplibs/openkal-llvm-runtime#76）。
- **mtest 0.10.0（mcpplibs.mtest、.manifest、.gtest、.capi）。** 程序超时时先记录它的进程（Linux 上为程序、它启动的进程与其进程组，
  含状态、等待的内核函数、处理器时间与结束请求对它的作用；其他系统为程序本身），再请求它结束，在宽限（`grace`，缺省 2 s）后
  记录仍在运行的进程并结束其单元；`timeout_record = false` 不记录（mcpp-community/mtest#25）。
- **openkal 0.26 一族，一次变更：openkal 0.26.0、openkal-kit 0.3.2、openkal-linux 0.27.0、openkal-macos 0.24.0、
  openkal-windows 0.23.0、openkal-freebsd 0.2.0、openkal-uefi 0.12.0、openkal-dos 与 openkal-dos-tools 0.2.0、
  openkal-svr4 0.2.0、openkal-posix 0.2.0、openkal-emscripten 0.15.0、openkal-opensbi 0.10.0。** 规范条款 7.6：
  启动的参数向量与环境只受环境自身的界限约束，环境因大小拒绝的启动报告 `kal_err_no_space`（条款 11 第 64 条）；
  各实现删除自己的条数界限（此前 512 项、报告内存不足），内核的 `E2BIG` 与 Windows 的长度拒绝转换为该值。
  条款 7.18：单元引用写明系统的启动与进程空间，较早启动的引用与已由另一出生的程序持有的标识回答 `empty`，
  另一空间与未保留原生标识的单元由 `kal_process_job_open` 以 `kal_err_not_supported` 拒绝，
  `KAL_PROCESS_PROP_JOB_OBSERVE` 只在能建立引用处声明（第 65 条）。一致性套件 0.11.0 增加 2,000 个参数、
  2,000 个变量与 1 MiB 参数的启动观察。测试工程的固定版本随之更新（mcpplibs/openkal#69 等）。
- **mcpplibs.os 0.4.5。** 启动因参数与环境的大小被拒绝时报告 `kal_err_no_space`（消息 `spawn-too-large`），上下文写明给出的参数与变量的个数和字节数；
  能否声明一个单元是属性 `units_observable()`；`env::kernel_layer()` 回答程序之下 openkal 层的版本；范围接纳 openkal 0.26 一族
  （openkal-linux 0.27、openkal-macos 0.24、openkal-windows 0.23、openkal-emscripten 0.15）（mcpplibs/os#25）。
- **mcpp.platforms 0.2.0。** 新增 GNU/Hurd（`x86_64-hurd`，Debian 基础库，版本与其运行的映像一致）与 Haiku（`x86_64-haiku`，hrev60431）两行，
  均可 `import std`（GCC 15 的 std 模块），并在系统映像中经 dirun 运行；两行在 Linux 主机上构建，Hurd 亦可在 macOS 上构建；
  Windows 主机不可（mcpp-community/mcpp#965），Haiku 在不区分大小写的文件系统上不可（mcpp-community/mcpp-platforms#5）。
- **mcpp.plugins 0.26.0。** `tools-steps` 的 glob 支持排除模式（`*` 可跨越 `/`）；`dist-apk` 在 javac 和 kotlinc 编译前清空
  class 目录，已移出包的源码不再把旧 class 带进下一次打包；`latest` 指向 0.26.0（mcpp-community/mcpp-plugins#60）。
- **openkal-platform 0.30.1。** 行 `i686-svr4-musl` 的链接声明程序头（`link/svr4.ld`）：与此前相同的三个段，不写 `PT_PHDR`。
  AT&T UNIX System V/386 Release 4.0 的内核会杀掉带 `PT_PHDR` 而无 `PT_INTERP` 的静态程序；仿真（ibcs-us）两种都接受。该行的程序
  首次在这个内核上运行并通过（QEMU 中的 Release 4.0 Version 3.0，本地一次）。成员版本不变（mcpplibs/openkal-platform#38）。
- **openkal-platform 0.30.0。** 新增行 `i686-svr4-musl`：UNIX System V Release 4 及其后裔的 i386 内核接口上的程序，建立在
  openkal-svr4 0.1.0 之上，该实现由提供者陈述为该行的 `kernel-abi` 层，系统 `svr4` 由平台自己陈述；运行器为 xim 的 `ibcs-us`
  （Linux x86_64 上对该接口的模拟，按需启用），未在 System V 内核上运行，档位为 `preview`。版本组取 openkal-musl 0.29.10 与
  openkal-llvm-runtime 0.20.4。需要 mcpp 2026.11.17.1（平台包陈述系统）。条目的 `platform_rows` 增加该行
  （mcpplibs/openkal-platform#36）。
- **openkal-svr4 0.1.0（新包）、openkal-musl 0.29.10、openkal-llvm-runtime 0.20.4。** openkal-svr4 是 openkal 在 UNIX System V
  Release 4 及其后裔（UnixWare、Solaris x86、OpenServer）的 i386 内核接口上的实现：七个接口（`abort`、`stream`、`memory`、`env`、
  `time`、`fs`、`terminal`），程序是经调用门进入内核的静态 ELF32，不链接也不读取系统的任何文件；仅在接口的模拟（xim 的
  `ibcs-us`，Linux x86_64）下运行过，未在 System V 内核上运行。行 `i686-svr4-musl` 由 openkal-platform 0.30.0 定义，该实现是其
  `kernel-abi` 层。openkal-musl 0.29.10 与 openkal-llvm-runtime 0.20.4 中，包不认识的系统取一般的选择（i386 的无系统头文件、
  builtins、486 的排除、分配器），此前这些选择以系统名单为条件；已有各行的选择不变（mcpplibs/openkal-svr4#1、
  mcpplibs/openkal-musl#100、mcpplibs/openkal-llvm-runtime#75）。
- **mcpp.plugins 0.25.0。** 新成员 `tools-steps`：多命令的步骤由成员描述为一组可移植操作（运行命令、touch、创建、删除、复制、
  软链接、把运行时匹配的文件收进列表等），由后端执行，值原样传递；后端在 mcpp 原生支持之前为 `cmake -P`
  （mcpp-community/mcpp#955）。`dist-apk` 与 `dist-apple` 改用它，不再有 shell 脚本作为动作程序；`latest` 指向 0.25.0
  （mcpp-community/mcpp-plugins#59）。
- **mcpp.plugins 0.24.0。** `dist-apk` 在 Windows 与 macOS 主机上与 Linux 一样打包：`d8`、`apksigner`、bundletool、Kotlin 编译器
  与 coursier 改由 JDK 的 `java` 直接运行其 jar，流水线的 `/bin/sh` 辅助脚本合为一个由 `java` 运行的 Java 源文件，任何步骤都
  不再需要 shell；CI 在 macOS 与 Windows 行打包 level 0 与 level 1。Windows 上 NDK 的 libc++ 模块源来自
  `xim:android-ndk-libcxx-modules`。`latest` 指向 0.24.0（mcpp-community/mcpp-plugins#58）。
- **mcpp.plugins 0.23.0。** 新增 `dist-deb` 与 `dist-rpm`：`mcpp pack --pkg-format deb|rpm` 把暂存树装到 `/opt/<name>`，并加上
  `/usr/bin` 启动器、桌面项与图标；由 `xim:nfpm` 写出，仅在打包时按需安装，主机无需 `dpkg-deb` 或 `rpmbuild`；未变的树重新打包得到
  相同字节。包的下限仍为 mcpp 2026.10.30.1；`latest` 指向 0.23.0（mcpp-community/mcpp-plugins#56）。
- **openlifa.openas 0.2.1、openlifa.openmui 0.4.1。** openas 的包自 0.2.1 起以 `src/sdk.cppm` 为库的根，归档与源码给出同样的
  三个模块（`openas`、`openas.conformance`、`openas.sdk`）；规范仍是 0.2。openmui 0.4.1 是规范 0.4：人的直接操作与接管
  （S-14、S-15）、主题范围（ST-4）、动效槽与内置配方（M-7 至 M-10）、TypeScript 的规范声明、核心组件的视图 schema、
  声明式数据文件的命名与 `$format`；`openmui.h` 的 `OMUI_SPEC_VERSION_MINOR` 为 4。两个仓库的设计分支已合入各自的 main。
- **openkal-uefi 0.11.2、openkal-musl 0.29.9。** openkal-uefi 以 `-fno-builtin` 编译：发布档下测量 UTF-16 名字长度的循环被替换为
  C 库的 `wcslen`（其 `wchar_t` 为 32 位），列目录给出 `f2.` 而不是 `f2.txt`，固件拒绝改名（mcpplibs/openkal-uefi#20）。openkal-musl
  的 `chdir` 释放此前工作目录的句柄（DOS 的实现有 32 个目录，围绕每次列举改变目录的 shell 此后无法 `opendir`）；卷之下以分隔符
  开头的名字是当前目录所在卷的根（`/work` 即 `C:/work`）（mcpplibs/openkal-musl#98）。

- **djgpp-platform 0.2.0。** 运行器取 dirun 0.6.0 与 dosbox-staging 0.83.0-2（openkal-platform 的 DOS 行所用的包），运行指名的文件
  （`mcpp run --file`、`[test] files`）到达程序的工作目录；0.1.0 的 dirun 0.3.0 不放置这些文件，程序以状态 1 结束且无输出。运行器陈述
  `enabled = false`，与其他启动机器的运行器一致，以 `[target.i586-dos-djgpp] runner = true` 启用。条目列出它提供的行
  `i586-dos-djgpp`（`platform_rows`），并写明清单路径；测试成员 `tests/examples/djgpp-platform` 为该行指名此版本，该行由包自己的
  CI 构建与运行（mcpplibs/djgpp-platform#2）。

- **mcpp.platforms 0.1.0（新包）。** 引擎不携带的系统的行：FreeBSD 14.5、NetBSD 10.2 与 OpenBSD 8.0，各为 x86_64 与 aarch64；每行的基础
  （xim 的 sysroot 包）与可引导该系统映像的运行器（FreeBSD 两种架构，NetBSD 与 OpenBSD 的 x86_64）。NetBSD 的 C++ 层为从源码构建的
  libc++（`llvm.libcxx`），因此在 GCC 10 的 libstdc++ 基础之上 `import std` 成立。项目以一个 `cfg` 表选择这些行，`runner = true`
  同意行的运行器；这些行在 Linux 宿主（x86_64、aarch64）上构建。条目列出其六行（`platform_rows`）；需要 mcpp 2026.11.17.1
  （mcpp-community/mcpp-platforms#1）。
- **openkal-platform 0.29.1（版本组补丁）。** 版本组取 openkal-uefi 0.11.1（Shell 的参数从加载选项中划分，引号内含空白的参数完整到达）
  与 openkal-dos、openkal-dos-tools 0.1.1（栈取自 `PT_GNU_STACK`，位于保护页之上）；`i686-dos-musl` 以 1 MiB 栈链接；UEFI 运行器取
  dirun 0.6.0 与 ovmf 9.2.4-4（应用得到可写的 FAT32 盘），FreeBSD 运行器取磁盘映像 14.5-1（命令在 `mcpp run --file` 交付的文件所在
  目录中运行）；构建取 mcpp.plugins 0.22.1。需要 mcpp 2026.11.16.1（mcpplibs/openkal-platform#34）。
- **mcpp.plugins 0.22.1。** 成员经 mcpplibs.os 0.4.4 访问系统：0.4.0 钉住 openkal 0.24.0，与含 openkal 0.25 的依赖图（openkal-platform 0.29）不能协调。包的下限仍为 mcpp 2026.10.30.1；`latest` 指向 0.22.1（mcpp-community/mcpp-plugins#55）。
- **openkal-platform 0.29.0。** 启动机器或创建前缀的运行器声明 `enabled = false`（UEFI、DOS 与新增的宿主行运行器），由项目或本机启用；`x86_64-freebsd-musl`、`aarch64-freebsd-musl` 经 dirun 在 xim 的 FreeBSD 磁盘映像中运行，
  `x86_64-windows-musl` 在 x86_64 Linux 上经 Wine 运行；UEFI 运行器传递 `--` 之后的参数，并要求 dirun 0.5.0 与 ovmf 9.2.4-3（其配置陈述 UEFI Shell 的引用规则，含空白的参数作为一个参数到达程序）；
  okrun 增加宿主 `macos-x86_64` 与 `linux-i686`。版本组随 openkal-musl 0.29.8 与 openkal-uefi 0.11.0；需要 mcpp 2026.11.16.1（mcpplibs/openkal-platform#33）。
- **openkal-uefi 0.11.0；openkal-musl 0.29.8。** openkal-uefi 在固件的简单文件系统上提供 `openkal.fs`（程序所在的卷，名为 `/`），读取 Shell 的参数，并在 `EFI_RNG_PROTOCOL` 上提供 `openkal.random`（固件未安装时为 `kal_err_not_supported`）；openkal-musl 0.29.8 在 `cfg(os = "uefi")` 下接受 openkal-uefi 0.11。二者属于 openkal-platform 0.29.0 的版本组。
- **mcpp.plugins 0.22.0。** dist-web 的页面是该格式唯一的可分发物，长期运行的 `web` 运行器（emrun）提供该目录并打开页面；
  被拒绝的请求以警告陈述；mcpp 2026.11.16.1 起 dist-web 向引擎陈述它包装的程序（`mcpp::pack_program`，协议 19），
  多程序的包无需指名即打包该程序。包的下限仍为 mcpp 2026.10.30.1；`latest` 指向 0.22.0（mcpp-community/mcpp-plugins#54）。
- **openkal-platform 0.28.0。** 增加四行：`i686-linux-musl`（Linux 的 32 位行）、`x86_64-uefi`（openkal-uefi 0.10.0 之上的 UEFI 应用，
  OVMF 下由 dirun 运行；ok 映像也可作为被承载程序打包为 UEFI）、`i686-openkal`（i386 的 ok 映像）与 `i686-dos-musl`（openkal-dos 之上的 DOS 程序，
  仅为技术实验）。版本组随 openkal 0.25.3、openkal-macos 0.23.3、openkal-musl 0.29.6、openkal-llvm-runtime 0.20.3 与 openkal-image 0.6.3；
  需要 mcpp 2026.11.14.1（mcpplibs/openkal-platform#31）。
- **djgpp-platform 0.1.0（新包）。** DJGPP 构建的 32 位 DOS 程序的平台包：行 `i586-dos-djgpp`（COFF 目标文件、`.exe`、ILP32、
  执行系统 `dos`），其 GCC 由行的 GCC 目标 `i586-pc-msdosdjgpp` 指定（xim 包 `i586-pc-msdosdjgpp-gcc` 12.2.0），运行器为带
  DOSBox Staging 配置的 dirun。仅 C：DJGPP 的 GCC 12.2.0 不支持 C++ 模块的依赖扫描。它与 openkal 的 DOS 路线
  （openkal-platform 的 `i686-dos-musl`，社区默认）并存；需要 mcpp 2026.11.13.1（mcpplibs/djgpp-platform#1）。

### Changed

- **compat 描述符按维护者分两个目录：`pkgs/compat/` 与 `pkgs/mwrap-compat/`。** 命名空间为 `compat` 的 213 个包不再散在 `pkgs/<首字母>/` 下：本索引维护的在 `pkgs/compat/<name>.lua`，mwrap 集合需要的 53 个在 `pkgs/mwrap-compat/<name>.lua`（随 mwrap 2026.12.13.1 同步后为 54 个，新增 `compat.stb`），它们写在 mcpplibs/mwrap（`mcpp/index`），提交 mwrap 新版本时由 `tools/compat_index.py sync` 复制过来，不在这里编辑（`SYNC.toml` 记录目录哈希，`tests/check_compat_layout.py` 检查），也不带 `extensions.autoupdate`；`pkgs/m/mwrap.lua` 同样去掉了自动更新。身份不变，没有版本丢失。
- **工作区不再陈述索引，每个成员陈述自己测试所经的索引。** 根 `mcpp.toml` 的 `[indices] compat = { path = "." }` 由位置读取
  （2026.10.10.1 弃用，2027.1 移除）；149 个成员改为各自写 `compat = { path = "<到检出的相对路径>" }`，与已以其他名字指向检出的
  79 个成员同形；57 个 mwrap 成员与 5 个 mtest 示例为避开根的重定向而写的空 `[indices]` 删去。改用 `[workspace.indices]` 不可行：
  它按名字合并，79 个成员会得到同一检出的两个名字，安装以 ambiguous 失败（mcpp 2026.11.22.1 起以 `index-location-named-twice`
  拒绝）。29 个成员清单的依赖选择器去掉引号（父包与子包并存者除外）。`tests/test_prepare_mwrap_indices.py`、docs/mwrap.md、
  docs/repository-and-schema.md 随之改写。
- **28 个封装包发布模板修订，模板写不加引号的选择器。** fribidi 1.0.16.1、imgui 1.92.8.1、libarchive 3.8.7.1、libpng 1.6.43.1、
  lua 5.4.7.1、miniaudio 0.11.25.1、pocketpy 2.2.0.1、quickjs_ng 0.17.0.1、sdl3 3.4.18.1、xxhash 0.8.3.1、xz 5.8.3.2、zlib 1.3.2.1、
  zstd 1.5.7.1、accesskit 0.23.1.1、box2d 3.2.0.1、concurrentqueue 1.0.5.1、dr_libs 2026.03.03.1、freetype 2.13.3.1、godot_cpp
  10.0.0.1、harfbuzz 14.3.0.1、libc 17.0.0.1、libvpx 1.17.0.1、libwebp 1.5.0.1、llamacpp b10069.2、md4c 0.5.3.1、mimalloc 3.6.1.1、
  opus 1.6.1.1、sheenbidi 3.0.0.1（各包最新标签的 `templates/**/mcpp.toml.in` 测得写 `"{{self.name}}"`）。原有 CN 镜像的包在
  `mcpp-res/mwrap-<名>` 发布同一字节。llama.cpp-m 的 `mwrap-b10069.1` 打了标签而未发布（其发布门禁所在的 runner 映像换了 clang，
  API 快照的读法不同），`b10069.2` 带同一改动。
- **compat.onnxruntime 以 `license_files` 陈述 SDK 的许可文件**（`LICENSE` 与 `ThirdPartyNotices.txt`）。mcpp 2026.11.17.1 在每种打包模式中
  把它们放在 `share/licenses/compat.onnxruntime/`；此前由 `deploy` 放在程序旁的 `licenses/onnxruntime/`。包装的 LICENSE 与 NOTICE
  仍由 mcpplibs.mwrap.onnxruntime 自己的 `deploy` 放在 `licenses/onnxruntime/wrapper/`。
- **compat.libgbm、compat.vulkan 与 compat.onnxruntime 以 `runtime_search_dirs` 陈述运行时搜索目录。** 同时写 `library_dirs`
  （旧拼写，只映射到运行时搜索）与 `link_library_dirs` 的包均已改为 `runtime_search_dirs` 加 `link_library_dirs`；只写
  `library_dirs` 的包不变（该拼写仍被读取）。docs/package-types 与 docs/descriptor-examples 用现行键名。

### Fixed

- **openkal-linux 0.28.11、openkal-macos 0.25.8、openkal-windows 0.24.10：同时接受 openkal 0.27.4 与 0.27.5。** 已发布的 mcpp 所用的 openkal-platform 0.33.14 指定 openkal 0.27.4；openkal 0.27.5 进入索引后，为 openkal 目标构建、且构建程序使用 `mcpplibs.os` 的工程取得两个 openkal，被 mcpp 2026.12.24.1 及以前的版本拒绝（`two libraries of the build program ... declare the module 'openkal.abort'`）。这些工程不需要修改。工作流 `openkal-target` 用已发布的 mcpp 在三个系统上构建并运行这样一个工程。
- **每日自动更新不再因一个上游失效而整体停止（#781）。** 个别包失败时 `scan` 仍给出其余包的计划，`propose` 此前随之跳过，从 2026-12-16 起没有创建任何升级 PR；现在照常为其余的包创建，失败的包仍使运行变红。全部版本都不能安装、且 `tests/data/versions-not-installing.tsv` 写明原因的包，不再要求声明 `autoupdate`：`aimol.tensorvia-cpu` 的上游仓库已不存在，描述符与已发布的版本保留。`huxerui.map` 与 `huxerui.interaction` 的上游同样不存在（#1137），其描述符未改动，每日扫描继续报告它们。

- **compat.zlib 共享形态带 SONAME `libz.so.1`（#270）。** 工程用 `linkage = "shared"` 取 `compat.zlib` 时，产出的库原先叫 `libcompat_zlib.so` 且没有 SONAME，而预构建库（libgio、libpng 等）要的是 `libz.so.1`：进程里于是有两份 zlib，带版本的引用还会绑到无版本的定义（实测：`libpng16` 经 `dlopen` 载入后，进程映射了 `libcompat_zlib.so` 与 `xim-x-zlib/1.3.1/lib/libz.so.1.3.1` 两个文件）。现在 `targets = { zlib = { kind = "lib", soname = "libz.so.1" } }`：共享形态的库带 SONAME `libz.so.1`，同名别名放在可执行文件旁，同一情形下进程只映射工程自己的那一份。issue 里担心的 `$ORIGIN` 与依赖包 `runtime_search_dirs` 的次序已实测：RPATH 里 `$ORIGIN` 在 `subos/default/lib` 之前，工程的赢。前置条件早已满足：索引的 `min_mcpp` 是 2026.9.18.3，高于该键被静态目标接受的 2026.8.28.2。新增 `tests/members/zlib-shared`（Linux）：`dlopen("libz.so.1", RTLD_NOLOAD)` 必须已载入且就是本程序调用的 zlib；在没有 SONAME 的描述符上该测试失败。静态（默认）形态不变。

- **compat.glx-runtime 与 compat.libgbm：在与 xlings 共用的 home 中可以安装。** 安装钩子此前只从 SubOS 的视图取用 GL、GBM 的库；mcpp 使用机器上已有的 xlings 时只向其存储安装，不改动该 home 的 SubOS，视图中没有这些库，钩子以「libGL.so.1 is not in this subos」失败（mcpp-community/mcpp#1115）。现在取用已声明依赖的载荷目录；视图中有同名文件时仍以视图为准（glx-runtime），载荷目录不可得时退回视图（libgbm）。版本不变：此前安装成功的机器上内容相同。glx-runtime 的描述符归 mcpplibs/mwrap，本处为其修正的镜像（`tools/mwrap-compat/SYNC.toml` 的 `hotfix`）。
- **compat.curand 在 LLVM 构建的程序上可加载。** `libcurand.so.10` 需要 `libgcc_s.so.1`；以 LLVM 构建的产物链接 compiler-rt 与
  libunwind，不加载它，mcpp 的运行时闭包检查拒绝该程序（`libgcc_s.so.1 not found on the search path`，linux llvm 行的
  cuda-curand 成员）。compat.curand 依赖 `xim:gcc-runtime`，并把其中的 `libgcc_s.so.1` 与 glibc 的兼容桩一同链接进库目录，
  与 compat.sycl-runtime 同形。
- **compat.libarchive 去掉 Linux uapi 功能的条件改为 `cfg(all(linux, kernel-abi = "openkal"))`。** 此前的条件
  `c-abi = "musl"` 本为 openkal 的图，也命中原生 musl 工具链（`musl-gcc`），而后者自带内核头文件；功能缺席的是内核接口这一层，
  不是 C 库。macOS 上的 `-U__APPLE__` 同样改按 `kernel-abi` 选择。
- **Windows 上静态库为每个包含其头文件的单元陈述静态 API 宏（archive 与 libarchive-bundle 启动即崩溃的根因）。** `lzma.h` 与
  `archive.h` 在未定义 `LZMA_API_STATIC`、`LIBARCHIVE_STATIC` 时声明 dllimport；使用方经 lld-link 为本地定义造的 `__imp_` 槽调用，
  回收无引用节的链接（mcpp 2026.11.9.1 起测试的链接）丢弃槽后的函数，首次调用跳到映像首字节（退出 133）。MSVC 的 link.exe 保留
  这些函数，lld-link 不保留（mcpp-community/mcpp#1002）。compat.xz、compat.libarchive、compat.fribidi（此前宏只在 Windows 的私有
  cflags）与 compat.libcoro（此前为私有 `defines`）改为由 `default` 蕴含的 `staticlib` feature，与 compat.curl、compat.c-ares 同形；
  compat.cpptrace、compat.libassert、compat.yaml-cpp 原以 `#include_next` 垫片传递宏，改为同一 feature，垫片删去（垫片不能用于
  cl.exe）。docs/repository-and-schema.md 原称 feature 的 `defines` 只作用于包自身，与 mcpp 不符，已改正。windows-2022 上以修正复测，
  两个成员通过。
- **compat.sdl2 与 taskflow.taskflow 在 clang 23 的 MSVC ABI 下编译（修订 1）。** clang 23 把 `_m_prefetch` 作为内建函数，SDL 2.32.10
  的 `SDL_endian.h` 在该 ABI 下定义它，compat.sdl2 在 install() 中移植上游 SDL2 分支以 `!_SDL_HAS_BUILTIN(_m_prefetch)` 保护的一行；
  taskflow 4.1.0 的 `tfprof.hpp` 以 `static inline` 定义两个命名空间作用域的函数，两个模块分区的全局模块片段各包含一次而修饰名相同，
  taskflow.taskflow 在 install() 中改为 `inline`。
- **compat.c-ares：`CARES_STATICLIB` 传给使用方（Windows 上 gRPC 启动即崩溃的根因）。** 此前只有包自身以该宏编译，使用方看到的 `<ares.h>` 把每个入口声明为 `__declspec(dllimport)`，经 lld-link 本地补全的 `__imp_` 槽调用静态库（LNK4217）。lld-link 在不带 `/DEBUG` 时默认 `/OPT:REF`，该槽不保住它的定义：定义所在目标文件只因随后被丢弃的代码而载入时，定义被丢弃、槽内为映像基址。gRPC 的 `ares_library_init` 正是如此，`grpc_init` 跳到 PE 头（0xC0000005，mcpp 报 exit 133）；四行 C 即可复现（llvm 23.1.3）。上游的 Bazel（`defines`）与 CMake（INTERFACE 定义）都把该宏传给依赖方；此处按 compat.curl 的写法以 `default` 隐含的 feature `defines` 传递。在装有旧 compat.c-ares 的 home 上实测生效，无需 packaging revision；gRPC 的模块测试在 Windows 默认链接参数下通过（grpc-m#10）。
- **mcpp.plugins 0.23.1。** `dist-apk` 把构建程序在输出目录（`mcpp::out_dir()`、`target/`）中生成的 Java 或 Kotlin 根只作为
  `javac` 动作的输入，不再为其声明永远无法命中的重跑 glob，消除每次构建的警告。`latest` 指向 0.23.1
  （mcpp-community/mcpp-plugins#57）。
- **openkal-platform 0.28.1（版本组补丁）。** okrun、okld 与工具取 openkal-run/openkal-ld/openkal-tools 0.6.4（okrun 以 uname 指名目标），
  C 库取 openkal-musl 0.29.7，openkal-macos 0.23.4；行与键不变（mcpplibs/openkal-platform#32）。
- **openkal-musl 0.29.7。** 在 hosted 安排中，`uname` 的 `sysname` 报程序所运行的系统（Linux、FreeBSD、Darwin、Windows_NT、UEFI、MS-DOS）；ok 映像仍报 `openkal`（mcpplibs/openkal-musl#96）。
- **mcpplibs.mwrap.recastnavigation 1.6.0.2（包装修订 2）。** 网格在每个平台上逐字节相同。1.6.0.1 的 Detour BV 树与 Recast 轮廓孔洞合并
  用 C 库的 `qsort` 排序，`qsort` 不稳定，glibc、macOS、Windows UCRT 与 emscripten 对相等键的排列不同，带并列键的网格（网格状布局
  很常见）因而得到不同的字节，其上的群体走到不同位置。补丁 0004 让这五处改用 `std::stable_sort`（同一比较函数，值得回馈上游）；新测试
  钉住分成四块的柱网大厅的字节与群体状态，各平台一致。消费者测试 `tests/mwrap/recastnavigation-path` 改用 1.6.0.2。
- **openkal-emscripten 0.14.3。** 描述符权限表（4096 个条目与 64 个根）的成员默认值为 -1，两张表因此是已初始化数据：每个 Web
  构建的程序带着约 80 KiB 不会用到的字节（一个交付预算 4,000,000 B 的站点因此超出 9,332 B）。默认值全部改为零，取用的槽位再设哨兵；
  emsdk 6.0.9、-O2 下 `g_entries` 与 `g_roots` 从 `.data` 移到 `.bss`，行为不变（mcpplibs/openkal-emscripten#22）。
- **openkal-image 0.6.4（openkal-run、openkal-ld、openkal-tools、openkal-bind）。** okrun 在匹配前对每个映像名作词法规整，绝对名与相对名
  一样：空分量（`//`）与 `.` 去掉，`..` 去掉前一分量；此前绝对名原样匹配，含 `//` 的名字被拒绝。发布工作流在发布时自动运行，每个
  发布都带产物，并增加 FreeBSD x86_64 与 aarch64（在 FreeBSD 机器中运行后附加）（mcpplibs/openkal-image#40）。
- **openkal-macos 0.23.4。** libSystem 的桩为 x86_64 列出 `__bzero`：clang 在该架构上把清零的 `memset` 降为 `__bzero`，无 SDK 的
  链接因此失败，`x86_64-macos-musl` 的发布构建对任何程序都失败；CI 在 Linux 上链接、在 Intel Mac 上运行（mcpplibs/openkal-macos#50）。
- **mcpplibs.mwrap.recastnavigation 1.6.0.1（包装修订 1）。** 群体的避障在每个平台上逐位相同。1.6.0 的 DetourCrowd 避障与 DetourTileCache
  有向盒绕过 Detour 自己的钩子直接调用 C 库的 `cosf`、`sinf`，而钩子本身也转给 libm：glibc、macOS、Windows UCRT 与 emscripten 相差
  一个 ulp，开启 `DT_CROWD_OBSTACLE_AVOIDANCE` 的群体因平台走到不同位置。三个补丁（`patches/`，预先应用在 `upstream/`，
  `documents.json` 记录每个文件在发布包中与打补丁后的校验和）：0001 改调 `dtMathCosf`/`dtMathSinf`（值得回馈上游）；0002 让钩子和
  Recast 求坡度的 `cosf` 使用 `port/DeterministicMath.cpp`（只用 IEEE 运算，遍历全部 float 实测误差 0.500000001 ulp）；0003 修正
  `adaptiveDivs` 为偶数时读取未初始化方向、32 方向 4 圈时写出数组末尾的上游缺陷（上游 issue #496、#798）。消费者测试
  `tests/mwrap/recastnavigation-path` 改用 1.6.0.1。
- **openkal 0.25.3。** 一致性套件是独立的 mtest 项目（`tests/cts/mtest.toml`）：引擎在套件目录启动程序并把运行记录存入
  `tests/cts/.mtest`。0.25.2 下引擎取仓库根的项目，记录写入根存储，交给运行器（Web 上的 `node`）的程序名按错误的目录解析。
  条款与声明无变化（mcpplibs/openkal#68）。
- **openkal-macos 0.23.3。** 构建程序只在请求了目标且链接不带 SDK 时提供 libSystem 的替身；它读取 mcpp 的 `MCPP_TARGET_SDK`
  （mcpp 2026.11.14.1）。在 Mac 上以 `--target aarch64-macos` 构建时链接带 SDK，替身的名字不再遮蔽 SDK 的 libSystem
  （`undefined symbol: strlen`）；较早的 mcpp 不设该变量，沿用原条件（mcpplibs/openkal-macos#49）。
- **openkal 0.25.2。** 一致性套件经弱引用到达每个名字而不要求其存在：丢弃无引用定义的链接保留实现所定义的名字，第 9 条的比较据此读取
  （第 11 条第 63 项）。仓库的测试采用 mtest 布局（`tests/unit`、`tests/e2e`，套件位于 `tests/cts`，原 `conformance/`）；
  `tools/run-conformance.sh` 的调用方式不变。声明无变化，按 0.25.1 编写的实现仍然符合（mcpplibs/openkal#67）。
- **mcpplibs.mwrap.meshoptimizer 1.3.1（包装修订 1）。** 库以 `-ffp-contract=off`、不开 fast math 编译：同样的输入在每个平台上逐位得到同样的
  meshlet、聚类与简化结果。1.3 按平台默认编译，arm64 把乘与加合成一次舍入，打乱的 48 × 48 网格得到的 meshlet 与 x86-64 不同（由一个
  消费者在 ubuntu-24.04-arm 上的测试发现）。上游源码不变；消费者测试 `tests/mwrap/meshoptimizer-simplify` 改用 1.3.1。
- **mtest 0.9.0.** 四个包的 0.9.0（同一标签、同一归档）：选择文件的 `!<id>` 排除该用例及其声明的用例，`?<id>` 只在用例被声明时选中、
  未声明时不报缺失；程序事件以 `"selection": ["except", "optional"]` 陈述这一能力（SPEC-017 P4.3，mcpp-community/mtest#24）。
  运行器据此按用例声明的子用例划分一个长用例。不含 `!`、`?` 的选择行为不变。
- **mtest 0.8.5.** 四个包的 0.8.5（同一标签、同一归档）：`e2e::run` 的结果在输出达到上限时如实说明——`outcome` 带回
  `out_truncated`、`err_truncated` 与 `held_open`，`command` 可声明各输出的上限（`out_limit`、`err_limit`，默认值不变），
  失败的 `succeeded`、`exited` 指出被截断的输出及其长度（mcpp-community/mtest#22）。其余行为不变。
- **mtest 0.8.4.** 四个包的 0.8.4（同一标签、同一归档）：测试程序在不能启动程序的系统上（`wasm32-emscripten`）可以链接——以命令探测的
  能力在该目标上于编译期回答“不具备”，不再触及进程接口；0.8.0 至 0.8.3 在该目标上链接不出任何测试程序。其余目标不变。
- **compat.glfw：Win32 后端以 `requires = { "mcpp:kernel-abi=windows" }` 陈述它直接调用的系统接口。** MSVC 行、MinGW-w64 载荷与
  mingw-w64-sysroot 基座都回答 `windows`，且本索引接受的每个 mcpp 版本都如此回答（载荷的 kernel-abi 即目标的系统）；openkal-musl
  经 openkal-windows 的 Windows 身份回答 `openkal`，没有窗口系统，在解析期以该要求被拒绝，不再在 `<windows.h>` 处编译失败。
  要求写在 `c-abi=ucrt` 上则会使 2026.11.3.1–2026.11.10.1 在 MSVC 上拒绝本包（这些版本对 MSVC 回答 `msvc`）。

- **compat.mimalloc：ok 映像不再链接 `-lpthread`、`-lrt`，Linux 不再链接 `-latomic`。** ok 映像（`<arch>-openkal`）原先读 `linux`
  块，链接时找不到这两个归档；新增 `openkal` 块，不列链接参数。`-latomic` 上游只在找到时才链接，mimalloc 的原子操作在本索引
  构建的各架构上都是无锁的，LLVM 工具链在图中 C 库之上没有这个归档。

### Chore

- **已安装模板的检查可选镜像。** `tests/mwrap/check_installed_template.py` 新增 `--mirror {GLOBAL,CN}`（默认 GLOBAL）；此前固定为 GLOBAL，发布时的 CN 验收只能手工执行。`--published-index --mirror CN` 下 xxhash-m 0.8.3 的封装归档首次即从 gitcode.com 取得。
- **已安装模板的检查拒绝写引号键的模板，并以 `--strict` 构建。** 引号键自 mcpp 2026.11.8.1 弃用、2027.2 移除；写它的 28 个封装包
  各发布一个修订（见 Changed），检查以这些修订为对象，不再为引号键放行弃用警告。该检查同时按新的位置核对 SDK 的许可文件，并为本次运行请求项目根的编译数据库（`MCPP_COMPILE_COMMANDS`；mcpp 2026.10.26.1 起只在
  请求时写出），模板生成的清单保持原样；`mcpp pack` 改用 `--pkg-format`。

- **mcpp.platforms 0.1.0 的条目列出每种宿主。** 条目此前只列 Linux，macOS 与 Windows 宿主无法安装该包
  （`has no build for windows`），它服务的行在这两种宿主上无法经索引构建（mcpp e2e 1116 测得）。包是一份陈述，
  各宿主使用同一个归档。 测试成员 `tests/examples/mcpp-platforms` 为这些行指名此版本；行由包自己的 CI 在三种宿主上构建。

- **CI 的 mcpp 由 2026.11.18.1 改为 2026.11.22.1**（validate、xpkgindex-update、openkal-compat 与 `tests/openkal/pins.toml`）：
  该版的默认平台为 openkal-platform 0.31.2，首次运行安装 gcc 16.2.0、ninja `1.13.2-mcpp.1` 与 patchelf 0.19.3，随带
  xlings 2026.11.21.1；缓存的依赖只在其编译时所用的模块接口下取用；已安装工具链的配套载荷取 store 持有的第一个声明；
  `[indices]` 中两项指向同一位置时拒绝（`index-location-named-twice`）。索引的客户端下界（`min_mcpp`）不变。该版命令行的 `@` 按写出的前缀选择
  （`--template ...@1.3` 渲染 1.3 下最新的 1.3.1），`tests/mwrap/check_installed_template.py` 据此检查模板写入的版本落在
  所请求的前缀之下，并读取所选版本的安装。

- **CI 的 mcpp 由 2026.11.17.2 改为 2026.11.18.1**（validate、xpkgindex-update 与 openkal-compat）：该版的默认平台为
  openkal-platform 0.29.2，行的对象格式与文件名读自数据（行、系统、格式的约定），mcpp.platforms 的 FreeBSD 行在 Windows
  宿主上以行的名字构建。

- **CI 的 mcpp 由 2026.11.17.1 改为 2026.11.17.2**（validate、xpkgindex-update 与 openkal-compat）：该版的默认平台为
  openkal-platform 0.29.1，安装 ninja `1.12.1-mcpp.1`，随带 xlings 2026.11.17.2。

- **CI 的 mcpp 由 2026.11.16.1 改为 2026.11.17.1**（validate、xpkgindex-update 与 openkal-compat），该版读取本索引陈述的
  `license_files` 与平台条目的 `platform_rows`（平台列）。

- **CI 的 mcpp 由 2026.11.9.1 改为 2026.11.10.1**（xpkgindex-update、openkal-compat 与 `tests/openkal/pins.toml`），以满足
  openkal-image 0.6.0 的版本下限。

- **CI 的 mcpp 由 2026.11.7.2 改为 2026.11.9.1**（xpkgindex-update、openkal-compat 与 `tests/openkal/pins.toml`），以满足
  openkal-platform 0.24.5 的版本下限。

- **validate：llvm 腿不再从 Ubuntu 镜像安装 ffmpeg 开发包，改为在 `/usr/include` 下放置 FFmpeg 公开头文件同名、内容为
  `#error` 的文件。** 文件名取自 compat.ffmpeg 描述符所指发布（按描述符的 sha256 校验）。宿主头文件一旦被包含即在包含处报错，
  比安装另一版本的头文件更直接地检验包含顺序；2026-11-06 起 ubuntu-26.04 运行器上 ffmpeg 依赖闭包（约 100 MiB）的下载在每个
  超时内都完成不了。

### Added

- **mcpplibs.mwrap.acl 2.1.0（新包）。** acl-m：Animation Compression Library 2.1.0（在给定误差内压缩骨骼动画片段与标量轨道，
  并在任意时刻回放）及其固定的 Realtime Math 2.2.0 的 C++23 模块，以 `export using` 在上游的命名空间 `acl`、`rtm`、`rtm::constants`
  里导出两库头文件的全部公开名字（197 个类型、454 个函数）；15 个内部链接的 `constexpr` 常量（`k_invalid_track_index`、
  `k_num_quality_tiers` 等）以原名、原类型和原值位于 `mcpplibs::mwrap::acl`。导出清单由 clang 读头文件推出并在 CI 中审计。封装仓库
  从上游发布包取源码（应用上游提交 0b06bd1 的一处修复），以 `RTM_NO_INTRINSICS`、`ACL_NO_INTRINSICS`、`-ffp-contract=off`、不用快速
  数学构建：同一个片段在 Linux x86-64 与 arm64、macOS、Windows、wasm32 上，dev 与 release，压缩字节与回放姿态的哈希相同（钉住）。
  不含 `io`（SJSON 读写）与引擎插件。消费者测试 `tests/mwrap/acl-clip`，安装后模板检查带 `--deploy`。GLOBAL 为 GitHub 发布资产，
  CN 为 GitCode `mcpp-res/mwrap-acl` 镜像，sha256 相同。
- **mcpplibs.mwrap.recastnavigation 1.6.0（新包）。** recastnavigation-m：Recast & Detour 1.6.0（由三角形构建导航网格、寻路、群体、
  带障碍物的分块网格）的 C++23 模块，以 `export using` 在全局命名空间导出 Recast、Detour、DetourCrowd、DetourTileCache 头文件的
  全部公开名字（99 个类型、75 个无作用域枚举的枚举项、170 个函数）；52 个内部链接的 `static const` 常量（`DT_VERTS_PER_POLYGON`、
  `DT_SUCCESS`、`RC_WALKABLE_AREA`、`RC_PI` 等）以原名、原类型和原值位于 `mcpplibs::mwrap::recastnavigation`。导出清单由 clang 读头文件
  推出并在 CI 中审计。封装仓库从上游 1.6.0 发布包取源码（不依赖 `compat.recastnavigation`：确定性要求库本身以 `-ffp-contract=off`、不用快速数学、各配置都定义 `NDEBUG` 编译，依赖的构建不接受消费者的这些标志；一个程序只链接两者之一），以这些标志构建：同一
  组三角形与群体在 Linux x86-64 与 arm64、macOS、Windows、wasm32 上，dev 与 release，网格字节与群体位置的哈希相同（钉住）。不含
  DebugUtils 与演示程序。消费者测试 `tests/mwrap/recastnavigation-path`，安装后模板检查带 `--deploy`。GLOBAL 为 GitHub 发布资产，
  CN 为 GitCode `mcpp-res/mwrap-recastnavigation` 镜像，sha256 相同。
- **mcpplibs.mwrap.jolt 5.6.0（新包）。** jolt-m：Jolt Physics 5.6.0（刚体与软体物理：形状、约束、查询、角色、载具）的 C++23
  模块，以 `export using` 在上游的命名空间里导出 `<Jolt/…>` 下各头文件的全部公开名字（`JPH` 450 个类型、127 个函数与运算符、
  6 个对象，及嵌套命名空间 `ClosestPoint`、`HalfFloatConversion`、`ScaleHelpers`、`StreamUtils`、`literals` 的名字）；50 个内部链接的
  常量（`cMaxPhysicsJobs`、`cDefaultConvexRadius`、`JPH_PI` 等；常量数组为 `std::array`）以原名位于 `mcpplibs::mwrap::jolt`。导出清单
  由 clang 读头文件推出并在 CI 中审计；`JPH::FPControlWord` 只在上游声明它的平台（SSE、Arm）导出。封装仓库从上游 5.6.0 发布包取
  源码并以跨平台确定模式构建（`JPH_CROSS_PLATFORM_DETERMINISTIC`、`-ffp-contract=off`、不用快速数学，`JPH_NO_DEBUG` 使各配置相同）：
  同一场景在 Linux x86-64 与 arm64、macOS、Windows、wasm32 上，dev 与 release，0、1、4 个工作线程，哈希相同（钉住）。不含调试
  渲染器、性能剖析、对象流与 GPU 计算后端。消费者测试 `tests/mwrap/jolt-world`，安装后模板检查带 `--deploy`。GLOBAL 为 GitHub
  发布资产，CN 为 GitCode `mcpp-res/mwrap-jolt` 镜像，sha256 相同。
- **mcpplibs.mwrap.basis_universal 2.50.1（新包）。** basis-universal-m：Basis Universal 2.50 转码器（把 KTX2 与 `.basis` 纹理转成
  像素或 GPU 自己的压缩格式）的 C++23 模块，`<transcoder/basisu_transcoder.h>` 在 `basist`、`basisu` 及其内部命名空间声明的
  603 个名字（148 个类型、273 个函数、70 个对象、112 个无作用域枚举的枚举项）以原名导出；头文件里 139 个内部链接的标量常量
  以原名位于 `mcpplibs::mwrap::basis_universal::<所在命名空间>`，11 个无法重新给出的内部链接名字（`static` 函数、常量表、
  非常量表达式的 `const float`）留给头文件。封装仓库逐字节收录 v2_50 发布包的 `transcoder/` 与上游随附的 Zstandard 解码器
  （`zstd/zstddeclib.c`），按上游默认方式构建（全部格式、KTX2、Zstandard），关闭浮点收缩；不含编码器。封装的测试读取上游
  自己的 KTX2 测试文件：ETC1S 照片转成 RGBA 像素与 BC7、ETC2、ASTC 块的哈希在四个平台行一致，同一幅 XUASTC 图的两种打包
  给出同一幅图。消费者测试 `tests/mwrap/basis-universal-transcode`，安装后模板检查带 `--deploy`。GLOBAL 为 GitHub 发布资产，
  CN 为 GitCode `mcpp-res/mwrap-basis-universal` 镜像，sha256 相同。封装修订 2.50.1（2.50 保留）：在每个目标上都启用不透明块的
  较大 ASTC 表（上游在 Emscripten 下关闭它），编译为 WebAssembly 时的 ASTC 块与原生构建相同；平台列表加入 emscripten。

- **mcpplibs.mwrap.libjpeg_turbo 3.2.1（新包）。** libjpeg-turbo-m：libjpeg-turbo 的 TurboJPEG API（JPEG 压缩、解压、无损变换）的
  C++23 模块，`<turbojpeg.h>` 的 7 个枚举、68 个枚举值、4 个类型、80 个函数以原名导出；头文件里的 43 个常量宏、9 个
  `static const` 常量与表、3 个带参数的宏（`tj3Init`、`TJSCALED`、`TJPAD`）以原名位于 `mcpplibs::mwrap::libjpeg_turbo`。
  封装仓库逐字节收录 3.2.1 发布包中 TurboJPEG 静态库的源文件，按上游的清单构建：不带 SIMD 扩展（C 代码，默认路径全程
  整数运算，各平台结果相同）、libspng 链接 `compat.zlib`（上游的 `WITH_SYSTEM_ZLIB`）、关闭浮点收缩。封装的测试里上游的
  `testorig.jpg` 解码结果与上游回归测试期望的 MD5 一致。消费者测试 `tests/mwrap/libjpeg-turbo-decode`，安装后模板检查带
  `--deploy`。GLOBAL 为 GitHub 发布资产，CN 为 GitCode `mcpp-res/mwrap-libjpeg-turbo` 镜像，sha256 相同。

- **mcpplibs.mwrap.manifold 3.5.5.1（新包）。** manifold-m：Manifold（始终保持流形的实体几何库）的 C++23 模块，以 `export using`
  在上游的命名空间里导出 `<manifold/manifold.h>` 与 `<manifold/polygon.h>` 的全部公开名字（`manifold` 36 个类型、10 个函数，
  `manifold::math` 16 个函数，`linalg` 10 个类型、116 个函数与运算符）；7 个内部链接的 `constexpr` 常量（`kPi`、
  `DEFAULT_SEGMENTS`、`linalg::identity` 等）以原名位于 `mcpplibs::mwrap::manifold`。导出清单由 clang 读头文件推出并在 CI 中审计。
  封装仓库从上游 3.5.5 发布包取源码并自行构建：与上游一样关闭浮点收缩（封装修订 3.5.5.1 补上，3.5.5 未入索引），
  单线程（`MANIFOLD_PAR=-1`，不依赖 oneTBB），同样的输入在各平台给出逐位相同的三角形（次序随标准库的排序而不同），不含 `CrossSection`（上游实现依赖
  Clipper2，3.5.5 中不依赖它的后端只是占位）。消费者测试 `tests/mwrap/manifold-boolean`，安装后模板检查带 `--deploy`。
  GLOBAL 为 GitHub 发布资产，CN 为 GitCode `mcpp-res/mwrap-manifold` 镜像，sha256 相同。
- **mcpplibs.mwrap.meshoptimizer 1.3、mcpplibs.mwrap.cgltf 1.15（新包）。** 两个 mwrap 包：meshoptimizer-m 以 `export using`
  导出 `<meshoptimizer.h>` 的全部公开名字（9 个类型、20 个枚举值、89 个函数），`MESHOPTIMIZER_VERSION` 在 `.macros` 中为同名常量；
  cgltf-m 导出 `<cgltf.h>` 的全部公开名字（72 个类型、102 个枚举值、37 个函数），并再导出 `.write`（`<cgltf_write.h>`）。
  本索引没有这两个库的 compat 包，封装仓库各自从上游发布包取源码（校验和在 `upstream/documents.json`）并自行构建；导出清单由
  各仓库的 `tools/surface.py` 从头文件推出并在 CI 中审计。消费者测试 `tests/mwrap/meshoptimizer-simplify`、
  `tests/mwrap/cgltf-inspect`，安装后模板检查带 `--deploy`（`STATIC_NOTICES`）；该检查读取生成的清单时同时接受带引号与
  点分两种依赖键。GLOBAL 为 GitHub 发布资产，CN 为 GitCode `mcpp-res/mwrap-<lib>` 镜像，sha256 相同。
- **mtest 0.8.3.** 四个包的 0.8.3（同一标签、同一归档；含未入索引的 0.8.1、0.8.2 的内容）：`bench::each` 的一次调用可以说明自己的组成
  （`part`、`time`、`value`），给出最慢的几次、超过上限的次数与分配计数；`bench::laps` 是同一测量的循环形式；
  程序单独运行时打印测得的数字，并按标识、名字或带 `*` 的模式选择用例。只增不改。
- **mtest 0.8.0.** 四个包的 0.8.0（同一标签、同一归档）：用例以 `only{}`、`except{}` 陈述其运行的平台与架构（mcpplibs.os 的名字），
  在场所之外跳过并说明原因；`capability` 在代码中声明机器能力，由程序在任一运行器下回答；`case` 事件新增可选字段
  `only`、`except`、`capabilities`、`reason`；`mtest ci coverage` 按用例陈述的场所检查。只增不改。
- **mtest 0.7.2.** 四个包的 0.7.2（同一标签、同一归档）：`mcpplibs.mtest.bench` 新增 `bench::each`，逐次计时并给出分布（`name`、`.p95`、`.p99`、`.max`、`.mean`、`.per_item`），
  测量体可暂停并声明条目数；只增不改。
- **mtest 0.6.3.** 四个包的 0.6.3（同一标签、同一归档）：`mcpplibs.mtest.cts` 让一致性套件对着一个主体运行
  （`cts::against`、`cts::needs`）——用例需要而主体声明不具备的能力记为跳过（`unsupported: …`），既不算通过也不算失败；
  运行要求而主体不具备的能力失败一次。协议不变。含 0.6.1（`skip_exit`：以退出状态判定的程序声明表示跳过的状态）与
  0.6.2（源码写出的版本与清单一致）；这两个版本未单独收录。
- **openkal-platform 0.26.0。** hosted 部分增加 `x86_64-freebsd-musl` 与 `aarch64-freebsd-musl`：openkal-freebsd 0.1.0
  standalone 之上的 openkal-musl 0.29.2，以及 openkal-llvm-runtime 0.20.1，链接为一个静态程序。版本组为 openkal-image 0.6.1、
  openkal-musl 0.29.2、openkal-llvm-runtime 0.20.1 与 openkal-freebsd 0.1.0，运行器的宿主包含 FreeBSD；要求 mcpp 2026.11.10.1。
  mcpp 2026.11.10.2 经此版本服务这两行。
- **openkal-freebsd 0.1.0（新包）、openkal-musl 0.29.1 与 0.29.2、openkal-llvm-runtime 0.20.1、openkal-image 0.6.0 与 0.6.1（openkal-run、
  openkal-ld、openkal-bind、openkal-tools）、mtest 0.6.0（mcpplibs.mtest、.capi、.gtest、.manifest），一次变更。**
  openkal-freebsd 在 FreeBSD 的系统调用接口上实现 openkal，可与系统 C 库并存（hosted），也可置于 openkal-musl 之下
  （`standalone`）；openkal-musl 与 openkal-llvm-runtime 增加 `x86_64-freebsd-musl` 与 `aarch64-freebsd-musl` 两行。
  openkal-run 只绑定其实现提供的接口（mcpp 2026.11.10.1 的 `MCPP_KERNEL_ABI_INTERFACES`），0.6.1 在 FreeBSD 上以
  openkal-freebsd 为缺省实现；openkal-musl 0.29.2 改用 openkal-ld ^0.6.0。mtest 0.6.0 实现 mcpp 测试
  规范中每个用例的检查计数、输出与测试会话，并在入口中声明。

- **openkal-posix 0.1.0。** 写在 POSIX C 库之上的 openkal 实现，为没有自身实现的系统服务；提供十五个接口（net、datagram、
  prof、debug 不提供，名字不定义）；声明 `requires = ["mcpp:c-abi"]`。新增成员 `tests/examples/openkal-posix`（Linux、macOS）。
- **openkal-musl 0.29.0 与 openkal-llvm-runtime 0.20.0，一次变更。** musl 的 `execvp`、`execvpe`、`execlp` 与 `posix_spawnp`
  按 `kal_env_system` 所述系统的约定查找程序（Windows：PATH 以 `;` 分隔，无后缀的名字依次试 `PATHEXT` 各后缀）；`link`、`linkat`
  经 `kal_fs_hard_link` 实现；声明 `requires = ["mcpp:kernel-abi=openkal"]`；依赖改为 openkal 0.25 一族。llvm-runtime 依赖
  openkal-musl `^0.29.0`，其测试改为 mtest 的用例。`tests/examples/openkal-musl` 与 `tests/examples/openkal` 改用新版本。
- **mcpplibs.os 0.4.4.** 两个平台模块加入系统的对象模型：`windows::com`（COM 与 Windows Runtime：套间、对象与按槽调用、
  `query`、`create`、`hstring`、`activate`、`factory`、`delegate`）和 `macos::objc`（Objective-C 运行时：`id`、`send<R>`、
  autorelease pool、类与选择子、框架、NSString、`define_class`、`block`）；每个目标都声明、只在自己的平台定义，镜像里不定义；
  库在首次使用时加载，不增加程序的链接输入（mcpplibs/os#24）。
- **openkal 0.25 一族，一次变更：openkal 0.25.0、openkal-kit 0.3.1、openkal-linux 0.26.0、openkal-macos 0.23.0、
  openkal-windows 0.21.0、openkal-emscripten 0.14.0、openkal-opensbi 0.9.0。** 规范新增 `kal_fs_hard_link`（按卷由
  `KAL_FS_PROP_HARD_LINKS` 回答，条款 11 第 59 条），`kal_process_stop_requested` 的字改为计数每次结束请求（第 60 条）；一致性
  套件按 mtest 测试协议报告，并核对实现清单的 `provides-interfaces`、`kal_interfaces()` 与导出名。各实现提供上述两项，测试改为
  mtest 的用例；openkal-emscripten 声明 `requires = ["mcpp:c-abi"]`。`tests/examples/openkal` 改用此族，新增成员
  `tests/examples/openkal-kit` 作为 kit 的直接使用者。kit 0.3.1 修正 `format_v4` 只写端口前三位数字的错误（8080 写作 080）。
- **mcpplibs.os 0.4.3.** 依赖改为同时容纳 openkal 0.24 与 0.25 两族的版本区间（openkal `>=0.24.0, <0.26.0`，各实现同理），
  mcpp 版本下限不变；openkal 实现以 mtest 测试自身时，经 mtest 到达 os 的图得以解析（mcpplibs/os#23）。
- **openkal-platform 0.24.5、openkal-image 0.5.4（openkal-ld、openkal-run、openkal-tools、openkal-bind）、mcpplibs.os 0.4.2，
  一次变更。** openkal-run 以能力 `mcpp:kernel-abi=openkal` 声明其 openkal 实现，并按系统给出缺省实现（`[defaults]`）；图中已有的
  实现优先。平台要求 mcpp 2026.11.9.1。os 0.4.2 新增 `fs::watcher`（mcpplibs/os#21），测试改为 mtest 的用例。
- **mcpplibs.cmdline 0.0.3.** `value_type<T>()` 声明选项取 `T` 类型的数字，解析时用 `std::from_chars` 校验，不合法即解析错误；
  `value_as<T>()` 读回。测试成员移到 0.0.3，并检验这两项。
- **mtest 0.5.2.** 四个包的 0.5.2：自启动副本的测试以对象 `child` 声明副本所做之事、以 `child_command` 启动之，
  故不再定义 `main`，同一目录的文件可为一个程序；库对 mcpplibs.os 的要求为 `^0.4.1`。测试成员移到 0.5.2。
- **mtest 0.5.1.** 四个包的 0.5.1：协议标记在只保留可达部分的链接（`--gc-sections`）中保留，`mcpp test`
  2026.11.9.1 以此链接测试程序。测试成员移到 0.5.1。
- **mtest 0.5.0.** 四个包的 0.5.0（同一标签、同一归档）：一次运行为一张有向无环图，关键路径为其约束链；Markdown 报告
  （mermaid 的图与甘特图）；每个用例的资源用量（`[monitor]`）；按用例跨进程调度；run 作用域夹具、资源池与组件。依赖
  mcpplibs.os 0.4.1。测试成员移到 0.5.0。
- **mcpplibs.os 0.4.1.** `stdio::capture` 在捕获期间把一个标准流保存为文件（经 openkal、C 库与期间启动的程序写出的内容），
  `text()` 交回内容并恢复该流；`process::resources` 给出本程序及其已回收子程序的处理器时间、最大常驻集与读写字节数。
  测试成员移到 0.4.1。
- **mtest 0.4.1.** 四个包的 0.4.1（同一标签、同一归档）：返回值的用例体不能通过编译；静态清单跨源文件读取
  项目自己的套件类型（`types_of`）；标签选择 `a&b` 表示同时具有两个标签的用例。测试成员移到 0.4.1。
- **mtest 0.4.0.** `mcpplibs.mtest`、`mcpplibs.mtest.gtest`、`mcpplibs.mtest.capi`、`mcpplibs.mtest.manifest` 的 0.4.0
  （同一标签、同一归档）：用例在名字之后声明其度量的界限（`at_most`、`at_least`），库在用例结束时判定（P6.5），列举、
  静态清单与各适配器携带同一界限；引擎增加 `analyze trend`，并以替换字符保存非 UTF-8 的输出。测试成员移到 0.4.0，
  `mtest` 成员增加一个带界限的 `Bench`。
- **mtest 0.3.0.** `mcpplibs.mtest`、`mcpplibs.mtest.gtest`、`mcpplibs.mtest.capi` 的 0.3.0 与新包
  `mcpplibs.mtest.manifest`（同一标签、同一归档）：一个对象即一个用例，类型即类别（`UTest`、`CTS`、`E2E`、`Bench`，
  `Suite` 不声明类别），名字之后的属性说明它如何运行（资源、时限、隔离、重试、诊断）并由其声明的用例继承；静态用例
  清单成为独立的包，读测试的工具不必链接测试库。测试成员 `mtest`、`mtest-gtest`、`mtest-capi` 移到 0.3.0，新成员
  `mtest-manifest` 检验清单。
- **mtest 0.2.0.** `mcpplibs.mtest`、`mcpplibs.mtest.gtest`、`mcpplibs.mtest.capi` 的 0.2.0（同一标签、同一归档）：
  `mcpplibs.mtest.manifest` 从源文本读出测试文件声明的用例（静态用例清单）；引擎增加 `[discover.<name>]` 组、
  用例属性、`--shard`、覆盖映射与 `list --static`。测试成员 `mtest`、`mtest-gtest`、`mtest-capi` 随之移到 0.2.0。
- **mcpp.plugins 0.21.0。** CMake 交叉构建在动作运行时使用引擎给出的编译器、标志、归档器与目标约定（链接可执行文件或共享库的
  交叉子项目需要 mcpp 2026.11.7.1）；加速器规则拥有各自的代码目标，SYCL 在一个请求中给出多个 NVIDIA 架构与 SPIR-V
  （mcpp#887）；`plugins-progress` 写出动作的可选进度；各成员经 mcpplibs.os 0.4.0 访问系统，不包含头文件。包的下限为
  mcpp 2026.10.30.1；`latest` 指向 0.21.0。
- **mtest 0.1.0.** `mcpplibs.mtest`, the C++ library of the mtest test system (cases, expectations, fixtures, bench,
  conformance and end-to-end helpers, no macro and no header, speaking the mtest test protocol); its GoogleTest
  adapter `mcpplibs.mtest.gtest`; its C ABI `mcpplibs.mtest.capi`. The three share one tag and one archive of
  mcpp-community/mtest, each descriptor naming its member's manifest. The test members `mtest`, `mtest-gtest` and
  `mtest-capi` consume them.
- **mcpplibs.os 0.4.0.** `is_openkal` names a build for the openkal target, as each `is_<platform>` names its own
  (`is_image` remains as a deprecated alias); `can_run_on(p)` and `on<P>(f)` ask one platform question of a native
  build and an image alike; the platform modules are defined in an image where it can answer them; the effective user
  and the creation mask are the kernel's answers. The test member `os` consumes 0.4.0.
- **mcpplibs.os 0.3.1.** A name in the long spelling (`\\?\C:\...`, `\\?\UNC\...`) is the name it spells: `locate` and
  every `os::fs` operation through it accept what `fs::extended` produces, which 0.3.0 refused with `errc::invalid`; the
  kernel layer is a compatible range. The test member `os` consumes 0.3.1 (it stayed on 0.2.9 when 0.3.0 was registered).
- **The openkal 0.24.2 patch group: a leaf and a platform patch, as one change.** openkal-llvm-runtime 0.19.2 keeps the
  volume of a name it rebuilds part by part (`lexically_normal`, `weakly_canonical`, `D:/a` / `/b`), which 0.19.1 lost
  on Windows (openkal-llvm-runtime#68), and openkal-platform 0.24.2 names it; no other member changes. The test members
  `openkal` and `openkal-platform` consume the 0.24.2 group. Written by `tools/family_release.py index` of
  openkal-platform.
- **The openkal 0.24.1 correction group, as one change.** openkal-platform 0.24.1, openkal-musl 0.28.1 (a directory's whole
  name kept, openkal-musl#83), openkal-llvm-runtime 0.19.1 (a name beneath a Windows volume is absolute,
  openkal-llvm-runtime#64) and the image family 0.5.1 (openkal-ld, -run, -tools, -bind: okrun over openkal-macos 0.22.1,
  indexed by #720). The members name one another by compatible ranges and the platform's version group selects the
  versions; this change was written by openkal-platform's `tools/family_release.py index`, which also verified each
  tag's GitHub archive against its GitCode mirror. The openkal members move to the group (runtime 0.19.1, platform
  0.24.1, musl 0.28.1, the 0.5.1 image family).

- **mcpplibs.mwrap.zlib 1.3.2、.zstd 1.5.7、.xz 5.8.3、.xxhash 0.8.3、.libarchive 3.8.7、.libc 17.0.0（新包）。** 六个 mwrap
  包装把头文件收敛到各自的包中（mcpp 设计记录 2026-11-07 D10）。前五个以 C++23 模块使用同版本的 compat 实现：函数、类型、
  枚举值以上游的全局名导出，常量宏与类型宏在 `.macros` 中为同名常量与别名，带参数的宏在 `<mwrap/<lib>/macros.hpp>`；
  导出清单由各仓库的 `tools/generate.py` 按 clang 读到的头文件生成并在 CI 中审计。`mcpplibs.mwrap.libc` 映射 ISO C17
  附录 B 的对象宏（`stdout()`、`errno()`、`EOF`、`INT_MAX` 等），实现为目标的 C 库。消费者测试 `tests/mwrap/zlib-compress`、
  `zstd-squeeze`、`xz-pack`、`xxhash-digest`、`libarchive-bundle`、`libc-stdio`，以及已安装模板与重定位许可检查（检查脚本以
  `STATIC_NOTICES` 表统一六个包的约定）。GLOBAL 为 GitHub 发布资产，CN 为 GitCode `mcpp-res/mwrap-<lib>` 镜像，sha256
  两处一致。`docs/mwrap.md` 补充 C 标准库这一实现来源。

- **openkal-macos 0.22.1.** The confinement rules are sized to the grants of each start; sixteen grants named near
  `MAXPATHLEN` no longer refuse a well-formed start with `kal_err_invalid`. OpenKal is the compatible range `^0.24.0`.
  First member of the openkal 0.24.1 correction group (mcpp design record 2026-11-07 §4.2.3).

- **The openkal test members consume the 0.24 group.** `openkal-tests` names openkal 0.24.0, Linux 0.25.0, macOS 0.22.1,
  Windows 0.20.0, LLVM runtime 0.19.0 and Emscripten 0.13.0; the platform, musl, tools and binding members name
  openkal-platform 0.24.0, openkal-musl 0.28.0 and the 0.5.0 image family. Under the 0.23 pins a 0.24 candidate could not
  share a build with the member.

- **openkal-musl 0.27.7.** Select public Linux 0.24.2 and image loader 0.4.5 without changing the C library implementation or ABI. All ten producer jobs pass; matching source mirrors are verified and the direct consumer follows the release.

- **openkal-image source family 0.4.5.** Loader, runner, tools and binding share the verified archive. The runner adopts Linux 0.24.2 unit-memory observation; okprof forwards complete environment values and child status. Both source consumers follow the release; hosted prebuilt tools and final engine qualification remain separate.

- openkal-linux 0.24.2: avoid reading unrelated process RSS during unit memory observation; preserve refused-query fallback, group charges and supervision cadence.

- **openkal-platform 0.23.7.** Image and hosted layers select musl 0.27.6 and LLVM runtime 0.18.7 consistently with the exact version group. The C library avoids redundant resolved-name property preflights; TLS, ThinLTO, loader, backend and hardening contracts remain intact. All four producer hosts passed; the hosted platform consumer follows the release. Final clangd cold CPU qualification remains separate.

- **openkal-llvm-runtime 0.18.7.** Both allocator arrangements select musl 0.27.6; the C++ runtime implementation is unchanged. All ten producer checks passed, including native/cross-target behavior, four-host images and the unchanged L2 workload thresholds. GLOBAL and CN source archives are verified before registration; the conditional runtime test member follows the release.

- **openkal-musl 0.27.6.** Resolve names through the optional operation without a redundant directory-property query, preserving weak-entry and unsupported fallbacks, lexical handling, errors and output bounds. All ten producer checks passed, including native compatibility controls and the same images on four hosts. GLOBAL and CN archives have the same verified SHA256; the direct C-library test member follows the release. Final clangd cold CPU qualification remains separate.

- **openkal-platform 0.23.5.** Image layers and the version group select musl 0.27.5 and LLVM runtime 0.18.6 for scoped routing scratch. The loader, tools, backends and hardening selections are retained. All four producer hosts passed; the hosted platform test member follows the release.

- **openkal-llvm-runtime 0.18.6.** Both allocator arrangements select musl 0.27.5 for scoped routing scratch with image automatic zeroing retained. The C++ runtime implementation is unchanged. All ten producer checks passed; the openkal test member follows the release. GLOBAL and CN source archives have the same verified SHA256.

- **openkal-musl 0.27.5.** Scope routing scratch to the syscalls that use it and avoid large temporary initialization on empty descriptor unlocks and ordinary null-name rejections, while retaining image automatic zeroing and existing refusal/ownership behavior. All ten producer checks passed, including the same regression image on four hosts. GLOBAL and CN source archives have the same verified SHA256; the direct C-library test member follows the release.

- **openkal-platform 0.23.4.** Both image and hosted arrangements select loader/tools 0.4.4, musl 0.27.4 and llvm-runtime 0.18.5. Kernel backend pins and compile/link conventions are unchanged. The hosted platform test member follows the release; mcpp remains 2026.11.3.1. GLOBAL and CN source archives have the same verified SHA256.

- **openkal-llvm-runtime 0.18.5.** Both allocator arrangements select openkal-musl 0.27.4, which propagates image loader 0.4.4. The C++ runtime implementation is unchanged. The openkal test member follows the release. GLOBAL and CN source archives have the same verified SHA256.

- **openkal-musl 0.27.4.** The image dependency selects openkal-ld 0.4.4 for the partial mapping correction. The C library implementation and hosted kernel backend pins are unchanged. The Linux test member follows the release. GLOBAL and CN source archives have the same verified SHA256.

- **openkal-ld, openkal-run, openkal-tools and openkal-bind 0.4.4.** A refused later mapping run is copied without overwriting earlier read-only views; copied instructions are published separately. The correction passed four-host execution and the original Windows clangd startup and semantic replays. GLOBAL and CN source archives have the same verified SHA256.

- **mcpplibs.os 0.2.9.** Linux selects openkal-linux 0.24.1 for corrected read-only confinement, and hosted/image qualification uses platform 0.23.3. The C++ API and implementation are unchanged. The os test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **openkal-platform 0.23.3.** Both image and hosted arrangements select the corrected Linux confinement graph: Linux 0.24.1, musl 0.27.3, llvm-runtime 0.18.4 and image 0.4.3. It requires mcpp 2026.11.3.1. GLOBAL and CN archives have the same verified SHA256.

- **openkal-llvm-runtime 0.18.4.** Both allocator arrangements select openkal-musl 0.27.3, which propagates Linux 0.24.1 and image loader 0.4.3. The C++ runtime implementation is unchanged. The openkal test member follows the release for musl targets. GLOBAL and CN archives have the same verified SHA256.

- **openkal-musl 0.27.3.** The Linux dependency selects openkal-linux 0.24.1 for correct read-only confinement, and the image dependency selects openkal-ld 0.4.3. The C library implementation is unchanged. The Linux test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **openkal-ld, openkal-run, openkal-tools and openkal-bind 0.4.3.** The native Linux runner uses openkal-linux 0.24.1, which requires Landlock ABI 3 before claiming read-only confinement. Both image test members follow the release. All four packages share one source archive; GLOBAL and CN downloads have the same verified SHA256.

- **openkal-linux 0.24.1.** Read-only confinement requires Landlock ABI 3, which can restrict file truncation; earlier ABIs refuse a confinement request. The ABI probe cache uses atomic accesses. The openkal test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **mcpplibs.os 0.2.8.** Process options expose granted directories and rights, confinement requests, resource preferences and the system null device. The corrected platform 0.23.2 group is verified on native, hosted and four image hosts. The os test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **openkal-platform 0.23.2.** The corrected version group pins musl 0.27.2, llvm-runtime 0.18.3 and image tools 0.4.2; the published musl image edge now selects the same loader. It requires mcpp 2026.11.3.1. GLOBAL and CN archives have the same verified SHA256. The older published groups remain unchanged.

- **openkal-llvm-runtime 0.18.3.** The runtime pins openkal-musl 0.27.2, whose image loader edge selects openkal-ld 0.4.2. The openkal test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **openkal-musl 0.27.2.** The image dependency selects openkal-ld 0.4.2, matching the platform version group. The Linux test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **openkal-platform 0.23.1.** This release supersedes 0.23.0 and pins openkal-macos 0.21.3, openkal-musl 0.27.1, openkal-llvm-runtime 0.18.2 and openkal-image 0.4.2. It requires mcpp 2026.11.2.3. GLOBAL and CN archives have the same verified SHA256.

- **openkal-llvm-runtime 0.18.2.** The runtime pins openkal-musl 0.27.1 over openkal-macos 0.21.3, so hosted macOS programs receive their granted directories. The openkal test member follows the release. GLOBAL and CN archives have the same verified SHA256.

- **openkal-musl 0.27.1。** 在 openkal-macos 0.21.3 之上：macOS 上的 hosted 程序得到被授予的目录（本库的初始化函数先于实现的运行，
  实现改为从加载器的记录作答）。跨链接探针期望实现新导入的三个加载器名字；本库代码不变。测试成员 `openkal-musl` 随之移动。
  GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.4.2。** 在 openkal-macos 0.21.3 上构建 macOS 的运行器。测试成员 `openkal-tools`、`openkal-bind`
  随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-macos 0.21.3。** 在实现自己的初始化函数运行之前被提问时（链接在它之前的初始化函数，如 hosted 安排中 openkal-musl 的），
  参数、环境与启动者授予的目录取自加载器的记录（`_NSGetArgc`、`_NSGetArgv`、`_NSGetEnviron`）；此前被授予目录的 hosted 程序读到
  实现的默认目录（整个文件系统、可写）。测试成员 `openkal` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，
  sha256 两处一致。
- **openkal-platform 0.23.0。** openkal 0.23 的版本组（openkal-linux 0.24.0、openkal-macos 0.21.2、openkal-windows 0.19.0、
  openkal-musl 0.27.0、openkal-llvm-runtime 0.18.1、openkal-image 0.4.1）：映像在其基址上封存，运行器把它移到每次开机的基址并可从
  初始化快照启动；每个单元以帧指针、全局栈保护、零初始化局部变量、libc++ 快速加固、CET（x86_64）或 pac-ret 与 BTI（aarch64）
  编译，映像以 build-id 命名；okprof 列入平台工具；打包声明 `gzip` 时 okb 的映像压缩存放。要求 mcpp 2026.11.2.3（std 模块以平台的
  选项编译）。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-llvm-runtime 0.18.1。** 有分支保护时 compiler-rt 的 outline atomics 也能汇编（openkal-platform 0.23.0 在 aarch64 上的
  `-mbranch-protection=pac-ret+bti`）：libunwind 的同名 `assembly.h` 不再跟在 compiler-rt 的之后重定义 `GNU_PROPERTY`，目标文件带有
  `aarch64 feature: BTI, PAC`。测试成员 `openkal` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-llvm-runtime 0.18.0。** 建在 openkal-musl 0.27.0 之上（openkal 0.23），即 openkal-platform 0.23.0 所指的 C 库；加固与帧指针
  随平台的编译选项。测试成员 `openkal` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-musl 0.27.0。** 面向 openkal 0.23（openkal-linux 0.24.0、openkal-macos 0.21.2、openkal-windows 0.19.0）与
  openkal-image 0.4.1：各系统上的 `/dev/null` 交给启动的程序为环境的空设备；`realpath` 由环境回答；映像的 `dlopen` 放在其基址；
  初始化快照的两阶段（`__okrun_snapshot`、`__okrun_snapshot_start`）；`posix_spawn` 把程序持有的目录连同权限授予启动的程序；
  `okm_preopen_attenuate`（`<okm_preopen.h>`）按程序自己的请求衰减持有的目录（含记录）；卷下的名字按环境的规则比较（盘符大小写、
  两种分隔符）；mimalloc 的归还延迟随资源偏好。测试成员 `openkal-musl` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode
  `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.4.1。** 在 openkal-macos 0.21.2 上构建 macOS 的运行器：睡眠挂起当前上下文而不再自旋，单调时钟粒度
  每次启动相同，初始化快照不再因测得的差异被拒绝。测试成员 `openkal-tools`、`openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，
  CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-macos 0.21.2。** 单调时钟的粒度取内核的计时单位（`mach_timebase_info`，向上取整：arm64 为 42 ns，x86_64 为 1 ns），
  每次启动相同；此前以读数变化的差值测得，各次启动不同，openkal-image 的运行器在使用初始化快照前比较实现的事实，曾因此拒绝快照。
  测试成员 `openkal` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-macos 0.21.1。** 睡眠不再占用处理器时间：内核读取 `ulock_wait` 所等待的字时不处理缺页，对尚未驻留的页返回
  `EFAULT`；`kal_time_sleep` 等待的是一个从未写过的零字，每次等待立即失败，睡眠成了整段时长的自旋（在 arm64 与 x86_64 运行机上
  睡 200 ms 耗费 127 至 200 ms 处理器时间）。等待现在在 `EFAULT` 时读取该字后重试，睡眠所用的字位于当前上下文的栈上。测试成员
  `openkal` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.4.0。** 在 openkal 0.23 的实现上构建（openkal-linux 0.24.0、openkal-macos 0.21.0、openkal-windows
  0.19.0）：映像在每次开机选定的基址上放置，数据作为预备副本保存在用户缓存中；触页记录（`okprof record --what touch`、
  `okld touch`）按程序的资源偏好预读；初始化代码的快照每次开机生成一次、之后的启动直接映射（`OKRUN_SNAPSHOT=0` 关闭）；启动的
  花费随资源偏好（performance、balanced、economy）变化，`okrun cache` 列出并回收运行器的缓存；`okld bundle --compress` 写出压缩
  的 okb（okb 2）；okprof 成为 openkal-tools 的第三个程序。测试成员 `openkal-tools`（构建 okprof）、`openkal-bind` 随之移动。
  GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal 0.23.0；openkal-linux 0.24.0、openkal-macos 0.21.0、openkal-windows 0.19.0、openkal-emscripten 0.12.0。**
  映像在其基址上放置（`kal_exec_alloc_at`、placement note）；exec 区域返回时为零，可封存（`kal_exec_seal_part`）、预取、私有映射
  文件的部分（`KAL_EXEC_MAP_WRITE`）；按名字解析全部链接（`kal_fs_resolved_name`）与带属性的列举；目录授予的衰减（只读、不变、
  记录）与系统隔离（`KAL_SPAWN_CONFINE`）；缺页、故障报告、采样与触页记录；资源偏好（`kal_env_resources`、
  `KAL_SPAWN_RESOURCES_*`）与可用内存（`kal_memory_info`）。测试成员 `openkal` 随之移动，并观察基址上的区域、只读衰减、内存与
  资源偏好。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.3.2。** 在 openkal 0.22 的实现上构建（openkal-linux 0.23.0、openkal-macos 0.20.0、openkal-windows
  0.18.0）：映像启动程序时可以在位置上得到系统的空设备（`KAL_SPAWN_NULL_*`），自身无改动。测试成员 `openkal-tools`、
  `openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal 0.22.0；openkal-linux 0.23.0、openkal-macos 0.20.0、openkal-windows 0.18.0、openkal-emscripten 0.11.0。**
  `openkal.process` 的位置上的空设备：`KAL_SPAWN_NULL_IN`、`_OUT`、`_ERR` 使启动的程序在该位置读到输入结束、写入全部被接受并
  丢弃（属性 `KAL_PROCESS_PROP_NULL_STREAMS`）；Linux、macOS 在启动的程序一侧打开 `/dev/null`，Windows 为本次启动打开 `NUL`。
  openkal-emscripten 依 0.22 编写，无其他改动。测试成员 `openkal` 随之移动，并观察标志与流同处一个位置时被拒绝。GLOBAL 为
  GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-platform 0.21.1。** 版本组改为 openkal-image 0.3.1（记住的 okb 准入不再读取成员）、openkal-musl 0.26.1、
  openkal-llvm-runtime 0.17.1，carrier 为 openkal-run 0.3.1；其余与 0.21.0 相同。GLOBAL 为 GitHub 标签归档，CN 为 GitCode
  `mcpp-res` 镜像，sha256 两处一致。
- **openkal-llvm-runtime 0.17.1。** 建在 openkal-musl 0.26.1 上（openkal-platform 0.21.1 的版本组）；L2 的系统一侧改由 Clang 编译，
  使比较的是运行时而不是编译器。测试成员 `openkal` 随之移动。
- **openkal-musl 0.26.1。** 映像的加载器为 openkal-ld 0.3.1（openkal-platform 0.21.1 的版本组），其余不变。测试成员
  `openkal-musl` 随之移动。
- **openkal-ld/run/tools/bind 0.3.1。** 记住的 okb 准入不再读取成员：okrun 对此前在同一文件上比对过的成员只按形状准入
  （`okld_okb_admit_layout`：存储方式、在归档内、对齐），0.2.0 与 0.3.0 在这里计算归档声明的 CRC-32，每次启动遍历整个成员
  （clangd 的 71 MB 映像约 0.1 s 处理器时间）。测试成员 `openkal-tools`、`openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，
  CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **mcpplibs.os 0.2.7。** openkal 0.21 的实现（openkal-linux 0.22.0、openkal-macos 0.19.0、openkal-windows 0.17.0、openkal-emscripten
  0.10.0），接口不变；其上的 ok 映像选 openkal-platform 0.21.0。测试成员 `os` 随之移动。
- **openkal-platform 0.21.0；openkal-emscripten 0.10.0。** openkal 0.21 的版本组：openkal 0.21.0 与三个实现、openkal-musl 0.26.0、
  openkal-llvm-runtime 0.17.0、openkal-ld/run/tools 0.3.0；mcpp 2026.11.2.2 以它为内置的 `<arch>-openkal` 平台。openkal-emscripten
  0.10.0 按 openkal 0.21 编写，0.21 的增补都在它不提供的接口上，其余不变。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，
  sha256 两处一致。
- **openkal-musl 0.26.0、openkal-llvm-runtime 0.17.0。** openkal-musl 的分配器为嵌入的 mimalloc 3.6.1（`malloc-mimalloc`，默认；
  `malloc-mallocng` 保留 musl 自己的），匿名内存建在 `openkal.region` 上，定位读写不持锁，八个字符串函数按向量处理，普通互斥锁按
  glibc 的方式等待。openkal-llvm-runtime 建在其上（裸机选 mallocng），PE 与 Mach-O 上 `thread_local` 的析构读到自己的变量
  （emutls 在最后一轮才释放），并带 L2 的工作负载对比（`bench/`）。测试成员 `openkal-musl`、`openkal` 随之移动。CI 的 mcpp 移到
  2026.11.2.1：openkal-musl 0.26.0 以 `embed` 嵌入 compat.mimalloc，并陈述 `mcpp >= 2026.11`。GLOBAL 为 GitHub 标签归档，CN 为
  GitCode `mcpp-res` 镜像，sha256 两处一致。
- **mcpplibs.mwrap.mimalloc 3.6.1（新包）。** mimalloc-m：以 C++23 模块（`import mcpplibs.mwrap.mimalloc;`）使用 compat.mimalloc
  3.6.1。`<mimalloc.h>` 的函数、堆、arena、子进程、选项与 STL 分配器以上游的全局名导出；`.stats`、`.profile` 两个子模块对应
  `<mimalloc-stats.h>`、`<mimalloc-profile.h>`；上游的 `static inline` 辅助函数以同名适配在 `mcpplibs::mwrap::mimalloc`；值宏在
  `.macros` 中为常量，带类型参数的宏与 `mi_stats_t_decl` 留在 `<mwrap/mimalloc/macros.hpp>`。消费者测试
  `tests/mwrap/mimalloc-heap` 与已安装模板检查（`allocate` 模板与重定位后的许可文件）。GLOBAL 为 GitHub 发布资产，CN 为
  GitCode `mcpp-res/mwrap-mimalloc` 镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.3.0。** openkal 0.21 的一轮：okld 把不可写、文件与内存大小相同、与文件偏移模 64 KiB 同余且独占所在
  粒度的段从映像文件映射（`okld_host::map`，即 `kal_exec_map_part`），其余段照旧复制；每个重定位须写入可写段，否则拒绝映像；
  okrun 在程序运行期间保持映像文件打开。测试成员 `openkal-tools`、`openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为
  GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal 0.21.0；openkal-linux 0.22.0、openkal-macos 0.19.0、openkal-windows 0.17.0。** `openkal.exec` 的
  `kal_exec_map_part`：可执行区域的一部分由文件的字节构成（只读，或只读且可执行，属性 `KAL_EXEC_PROP_FILE`），加载器据此映射映像的
  指令与只读数据；结束的程序的处理器时间在句柄释放前可读。openkal-linux 以 `CLONE_VM | CLONE_VFORK` 启动程序、`kal_alloc` 按需
  切分；openkal-windows 不提供文件部分。测试成员 `openkal` 随之移动，并观察可执行区域的文件部分。
- **openkal-ld/run/tools/bind 0.2.0。** openkal 0.20 的一轮：运行器提供加载器接口 `openkal.prof` 与 `openkal.debug`，
  `okrun --prof=`（`OKRUN_PROF`）度量一个映像的调用、计数器与阶段，`okprof`（openkal-tools）记录、汇总与比较报告；
  `kal_debug_symbolize` 由映像文件的符号表给出地址的名字；okb 的准入按用户记住，同一文件的后续启动不再重读整个 okb。测试成员
  `openkal-tools`、`openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal 0.20.0；openkal-linux 0.21.0、openkal-macos 0.18.0、openkal-windows 0.16.0、openkal-emscripten 0.9.0。** 按偏移的传输
  （`kal_fs_read_at`／`kal_fs_write_at`，不用也不改位置）；程序与单元的内存用量（`KAL_PINFO_MEMORY`、`kal_process_job_usage`）与
  单元的内存限额（`kal_process_job_limit`，HARD／SUPERVISED）；可选接口 `openkal.region`（保留、分段提交、归还与丢弃、整体释放）；
  加载器提供的 `openkal.prof`／`openkal.debug`。测试成员 `openkal` 随之移动，并观察按偏移的传输、本程序的内存与区域。
  GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **compat.mimalloc 3.6.1。** 与 3.4.5 并存；同一份源文件列表同时写出两个版本的目录布局（3.6.1 分为 `alloc/`、`arena/`、
  `heap/`、`prim/`、`profile/`、`util/` 七个目录，新增 `profile/` 三个单元），列表中某版本没有的名字在该版本下不选中任何文件。
  按 c11 编译时补上 `_DEFAULT_SOURCE`（上游以 gnu11 编译；3.6.1 的 `prim/prim.c` 在 `prim/unix/prim.c` 声明它之前已包含头文件）。
  测试成员 `mimalloc` 随之移动。openkal-musl 0.26 将它嵌入为默认分配器。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res`
  镜像，sha256 两处一致。
- **openkal-platform 0.20.2。** openkal-musl 0.25.0、openkal-llvm-runtime 0.16.15：线程一起分配，`memcmp` 与 `strlen` 按字或向量。
  GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-musl 0.25.0；openkal-llvm-runtime 0.16.15。** 有第二个线程后，每个线程保留它释放的小尺寸类槽（≤ 2032 B），
  不经 mallocng 的锁取回：ok 映像中一次 malloc+free 在 1／2／4 线程下由 38.5／194／521 ns 降为 31／41／61 ns；`memcmp`
  每次比较 8 字节，`strlen` 每次 16 字节（x86_64 上 SSE2，其余按字）。单线程程序的行为不变。测试成员 `openkal`、
  `openkal-musl` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **mcpplibs.os 0.2.6。** openkal-macos 0.17.1；接口不变。其上的 ok 映像选 openkal-platform 0.20.1。测试成员 `os` 随之移动。
  GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-platform 0.20.1。** openkal-macos 0.17.1、openkal-musl 0.24.1、openkal-llvm-runtime 0.16.14、
  openkal-ld/run/tools 0.1.9：macOS 上上下文的标识不再每次进入内核。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res`
  镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.1.9；openkal-musl 0.24.1；openkal-llvm-runtime 0.16.14。** openkal-macos 0.17.1 的一轮：
  macOS 上的 okrun 与 openkal-musl 建在它之上，上下文的标识不再每次进入内核；格式与加载器不变。测试成员 `openkal`、
  `openkal-musl`、`openkal-tools`、`openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，
  sha256 两处一致。
- **openkal-macos 0.17.1。** `kal_task_current` 从系统库为每个线程保存的记录读取线程的内核标识（`pthread_threadid_np`），
  不再每次调用都进入内核；值不变。openkal-musl 经它取得 `errno`、线程指针与 ok 映像的每个（模拟的）线程局部变量，一次
  `clangd --check` 调用约 158 万次。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **mcpplibs.os 0.2.5。** openkal 0.19 的实现（openkal-linux 0.20.0、openkal-macos 0.17.0、openkal-windows 0.15.0、
  openkal-emscripten 0.8.0）；接口不变。其上的 ok 映像选 openkal-platform 0.20.0。测试成员 `os` 随之移动。GLOBAL 为
  GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-platform 0.20.0。** openkal 0.19 的版本组：openkal 0.19.0、openkal-linux 0.20.0、openkal-macos 0.17.0、
  openkal-windows 0.15.0、openkal-musl 0.24.0、openkal-llvm-runtime 0.16.13、openkal-ld/run/tools 0.1.8。GLOBAL 为 GitHub
  标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld/run/tools/bind 0.1.8；openkal-musl 0.24.0；openkal-llvm-runtime 0.16.13。** openkal 0.19 的一轮：
  okb 为每个映像成员记录 1 MiB 分块的 SHA-256（`files.<member>.chunks`），okrun 在多个上下文上同时校验各块，`okld bundle`
  写入、`okld bundle check` 两种摘要都校验；openkal-musl 的 `getpid` 为环境给出的标识，`kill(pid, 0)`、`getsid`、`getpgid`
  经 `kal_process_open_id` 回答另一程序是否在运行，`flock` 与 `F_OFD_SETLK[W]` 取打开文件的锁（`kal_fs_lock`），
  `SCHED_OTHER/BATCH/IDLE` 与 `setpriority` 为调用上下文的占用（`kal_task_set_priority`）；openkal-llvm-runtime 随之移动。
  测试成员 `openkal`、`openkal-musl`、`openkal-tools`、`openkal-bind` 的版本随之移动。GLOBAL 为 GitHub 标签归档，CN 为
  GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal 0.19.0；openkal-linux 0.20.0、openkal-macos 0.17.0、openkal-windows 0.15.0、openkal-emscripten 0.8.0。**
  `openkal.task` 增加两项：`kal_task_cores`（程序可运行于其上的处理器的物理核数，0 为无法回答）与
  `kal_task_set_priority`（调用者所在上下文对处理器的占用：DEFAULT、LOW、BACKGROUND，属性位 `KAL_TASK_PROP_PRIORITY`，
  升回被拒绝为 `kal_err_permission`）；规范 §1.1 写明边界：下层的东西不向上穿透，实现之间只在规范留名的余地内不同，绕过
  openkal 的使用者绑定它所绕到的东西。各实现：Linux 以 sysfs 拓扑与 SCHED_OTHER/BATCH/IDLE，macOS 以 `hw.physicalcpu`
  与 QoS 类，Windows 以处理器核心关系与后台模式，Emscripten 两者都答"无法回答／不支持"。测试成员 `openkal` 随之移动，
  并观察 0.19 的两项。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-platform 0.19.2。** openkal 0.18 的版本组，openkal-ld/run/tools 0.1.7、openkal-musl 0.23.2、
  openkal-llvm-runtime 0.16.12：Linux aarch64 上 okrun 在处理器表明有 SHA-256 指令时以其接纳映像。openkal 0.18.0 与三个
  实现不变。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld、openkal-run、openkal-tools、openkal-bind 0.1.7；openkal-musl 0.23.2；openkal-llvm-runtime 0.16.12。**
  Linux aarch64 上，加载器在处理器的 `ID_AA64ISAR0_EL1` 表明有 SHA-256 指令时以其求摘要（Linux 自 4.11 起模拟对标识
  寄存器的 `mrs`，先以 `uname` 读内核版本）；0.1.6 只在编译目标保证这些指令时使用（Apple arm64）。openkal-musl 钉
  openkal-ld 0.1.7，openkal-llvm-runtime 随之移动，二者源码不变。测试成员 `openkal`、`openkal-musl`、`openkal-tools`、
  `openkal-bind` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-platform 0.19.1。** openkal 0.18 的版本组，openkal-ld/run/tools 0.1.6、openkal-musl 0.23.1、
  openkal-llvm-runtime 0.16.11：okrun 在映像装入后释放它运行的文件，加载器以处理器的 SHA-256 指令求摘要、每个段只写
  一次。openkal 0.18.0 与三个实现不变。其 CI 以 mcpp 2026.10.31.3 测量（集合的 Windows 启动器建在 mcpp 自身 openkal
  行的平台上）。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-ld、openkal-run、openkal-tools、openkal-bind 0.1.6；openkal-musl 0.23.1；openkal-llvm-runtime 0.16.11。**
  okrun 在映像装入后释放它运行的文件，并在加载器交回时释放每个被依赖映像的文件：映像只以其副本常驻，不再同时以文件常驻
  （clangd.okb 约少 68 MiB）。加载器不保留指向所装入字节的指针（okld.h），以处理器的 SHA-256 指令求摘要（x86_64 的 SHA
  扩展；`__ARM_FEATURE_SHA2` 下的 ARMv8 指令），每个段只写一次。openkal-musl 钉 openkal-ld 0.1.6，openkal-llvm-runtime
  随之移动，二者源码不变。测试成员 `openkal`、`openkal-musl`、`openkal-tools`、`openkal-bind` 随之移动。GLOBAL 为
  GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **mcpplibs.os 0.2.4。** 按 openkal 0.18 的实现：openkal 0.18.0、openkal-linux 0.19.0、openkal-macos 0.16.0、
  openkal-windows 0.14.0、openkal-emscripten 0.7.0。其上的 ok 映像选择 openkal-platform 0.19.0（mcpp 2026.10.31.2 的
  openkal 行钉 0.18.0，其版本组为 openkal 0.17.1）。测试成员 `os` 随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode
  `mcpp-res` 镜像，sha256 两处一致。
- **openkal-emscripten 0.7.0。** 按 openkal 0.18.0 编写，提供的十二个接口不变；`openkal.map` 不提供（Emscripten 的文件
  `mmap` 是复制，无法满足共享区域的语义），链接时缺席。mcpplibs.os 0.2.4 的 `wasm32-emscripten` 由此解析；测试成员
  `openkal` 的 wasm32 行随之移动。GLOBAL 为 GitHub 标签归档，CN 为 GitCode `mcpp-res` 镜像，sha256 两处一致。
- **openkal-platform 0.19.0。** openkal 0.18 的版本组:openkal 0.18.0、openkal-linux 0.19.0、openkal-macos 0.16.0、
  openkal-windows 0.14.0、openkal-musl 0.23.0、openkal-llvm-runtime 0.16.10、openkal-ld/run/tools 0.1.5。以 Windows
  启动器打包(bundle-all、self-contained)需要 mcpp 2026.10.31.2。CI 的 mcpp 移到 2026.10.31.1(platform 0.18.0 起声明
  `mcpp >= 2026.10.30.1`),客户端下限不变。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal-musl 0.23.0、openkal-llvm-runtime 0.16.10。** openkal-musl 的文件 `mmap`、`munmap`、`msync` 经
  `openkal.map`(偏移按 `KAL_MAP_ALIGNMENT` 向下对齐,区域止于文件末尾);openkal-llvm-runtime 随之移动。测试成员
  `openkal-musl` 观察映射的文件,`openkal` 移到 0.16.10。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,
  sha256 两处一致。
- **openkal-ld、openkal-run、openkal-tools、openkal-bind 0.1.5。** okrun 以 `openkal.map`(私有、可写)映射它运行的映像
  或 okb,而不是整体读入内存,映像结束时释放;映像绑定 `openkal.map` 的三个函数。四个成员钉 openkal 0.18.0、
  openkal-linux 0.19.0、openkal-macos 0.16.0、openkal-windows 0.14.0。测试成员 `openkal-tools`、`openkal-bind`
  随之移动。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal 0.18.0、openkal-linux 0.19.0、openkal-macos 0.16.0、openkal-windows 0.14.0。** 新的可选接口
  `openkal.map`(`KAL_IFACE_MAP`):`kal_map_file` 把文件的一部分映射到地址空间(偏移为 `KAL_MAP_ALIGNMENT`,即
  64 KiB 的倍数;读或写、私有或共享),`kal_map_sync` 使共享区域的写入对文件读取可见,`kal_map_release` 按地址与长度
  释放。区域不越过文件末尾、不可执行;末页中文件末尾之后的字节读为零。三个实现分别以 mmap、mmap 与 section/view
  实现。测试成员 `openkal` 随之移动,并观察 0.18 的映射。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,
  sha256 两处一致。
- **mcpplibs.os 0.2.3。** 钉 openkal-linux 0.18.3:目录句柄以 `O_PATH` 打开,进程可搜索而不可读的目录中按绝对名
  启动的程序能被找到(Android 应用沙箱,mcpp-community/mcpp#857)。测试成员 `os` 随之移动。GLOBAL 为 GitHub 标签归档,CN 为 GitCode
  `mcpp-res` 镜像,sha256 两处一致。
- **openkal-platform 0.18.0。** 运行器声明 `hosts`(okrun 构建的系统与架构,即需要它的包能运行的地方);删除
  `universal`(打包只含命令命名的腿);版本组为 openkal-linux 0.18.3、openkal-musl 0.22.9、openkal-llvm-runtime
  0.16.9、openkal-ld/run/tools 0.1.4。需要 mcpp 2026.10.30.1;测试成员 `openkal-platform` 在本仓库 CI 的 mcpp 移到 2026.10.30.1 时随之移动。GLOBAL 为 GitHub
  标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal-musl 0.22.9、openkal-llvm-runtime 0.16.9。** openkal-musl 的 `pread`、`pwrite`、`preadv`、`pwritev`
  由定位、传输与恢复位置组成(此前返回 `ENOSYS`);openkal-llvm-runtime 在 ok 映像上导出 `__cxa_thread_atexit`,
  带析构的 `thread_local` 的映像可以封装。测试成员 `openkal`、`openkal-musl` 随之移动。GLOBAL 为 GitHub 标签归档,
  CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal-musl 0.22.8、openkal-llvm-runtime 0.16.8。** openkal-musl 钉 openkal-ld 0.1.4(本轮 openkal-image 归档);
  0.22.7 仍钉 0.1.3,与本轮平台的版本组不一致。openkal-llvm-runtime 随之移动。测试成员 `openkal`、`openkal-musl`
  随之移动。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal-musl 0.22.7、openkal-llvm-runtime 0.16.7、openkal-ld / openkal-run / openkal-tools / openkal-bind 0.1.4。**
  openkal-musl 钉 openkal-linux 0.18.3,并只在内部 overlay 在命令行上时为 C++ 定义 `restrict`:musl 的公开头写
  `__restrict`,而为每个 C++ 消费者定义的宏占用了程序自己的名字(clang 的 `TokenKinds.def` 把 `restrict` 作为宏
  实参传入)。openkal-llvm-runtime 随之移动;openkal-image 的四个成员钉 openkal-linux 0.18.3,okrun 与载体能在
  可搜索不可读的目录中启动程序。测试成员 `openkal`、`openkal-musl`、`openkal-tools`、`openkal-bind` 随之移动。
  GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal-linux 0.18.3。** 每个 `kal_dir`(含两个预开放目录)以 `O_PATH` 打开:在其下解析名字、在其中启动程序、
  描述它都不需要读权限,列举时另开可读的描述符。Android 应用沙箱(`run-as`,SELinux `runas_app`)中根目录的预开放以
  EACCES 失败,以绝对名启动的每个程序报告为找不到(mcpp-community/mcpp#857)。测试成员 `openkal` 移到 0.18.3。
  GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **mcpplibs.mwrap.libvpx 1.17.0(新包)。** libvpx-m:以 C++23 模块(`import mcpplibs.mwrap.libvpx;`)使用 VP9 编解码库
  libvpx 1.17.0 与 WebM 容器库 libwebm 1.0.0.32(建立在 compat.libvpx 与 compat.libwebm 之上)。根模块导出 libvpx 头文件的
  133 个类型、192 个枚举值、上游导出的 35 个函数与两个 VP9 接口(VP8 未构建,其接口不导出),头文件中 86 个类型化控制函数
  (`VPX_CTRL_USE_TYPE` 生成的 static 函数)在 `mcpplibs::mwrap::libvpx` 中同名适配;`mcpplibs.mwrap.libvpx.webm` 在各自
  命名空间导出 libwebm 的 mkvmuxer、mkvparser 与 libwebm(命名空间作用域常量为内部链接,其值在
  `mcpplibs::mwrap::libvpx::mkvmuxer` / `::mkvparser` 下同名提供);`mcpplibs.mwrap.libvpx.macros` 把 74 个宏映射为常量、
  函数与 constexpr 函数,其余(`vpx_codec_control` 等)留在 `<mwrap/libvpx/macros.hpp>`。描述符为 libvpx-m 的不可变
  `mwrap-1.17.0` 发布包(暂无 CN 镜像)。新增使用者 `tests/mwrap/libvpx-webm`:经类型化控制编码 VP9、mkvmuxer 封装、
  mkvparser 解析并解码(PSNR 下限)、两次封装字节相同,以及侧边头文件与 import 同时使用;validate.yml 新增已安装模板检查
  (wrapper 的 LICENSE/NOTICE 与两个库的 README、LICENSE、PATENTS、AUTHORS 在搬迁后的发布包中逐字节一致)。
- **compat.libvpx 1.17.0(新包)。** libvpx:WebM 项目的 VP9 视频编解码器(编码器与解码器;BSD-3-Clause,附 WebM 项目的
  免版税专利授权 PATENTS)。从 `v1.17.0` 标签归档构建上游 `configure --target=generic-gnu --disable-vp8 --enable-vp9
  --enable-multithread`(不含示例、工具、文档、单元测试、webm-io、libyuv)所编译的 101 个 C 源文件:通用 C 实现,无 SIMD、
  无汇编、无运行时 CPU 检测,同一配置在 x86-64 与 aarch64、Linux、macOS、Windows 与 `wasm32-emscripten` 上不变地构建。
  该配置生成的 `vpx_config.h`、`vpx_config.c`、`vpx_version.h` 与三个 RTCD 头(`vp9_rtcd.h`、`vpx_dsp_rtcd.h`、
  `vpx_scale_rtcd.h`)作为 `generated_files` 原样提供(私有头目录),只有描述宿主操作系统的三行改由预处理器决定:
  Windows 以外有 `pthread.h`、`unistd.h`(Windows 上 `vpx_util/vpx_pthread.h` 用 Win32 实现工作线程),glibc 与 Apple
  上有 `pthread_setname_np`;不带 pthreads 的 Emscripten 上 `CONFIG_MULTITHREAD` 为 0(单线程工作器依次执行各块)。
  `-ffp-contract=off`。使用者 `#include <vpx/vpx_encoder.h>`、`<vpx/vp8cx.h>` 等(上游安装布局)。url 为上游标签归档
  (暂无 CN 镜像);声明 `extensions.autoupdate`。新增测试成员 `tests/examples/libvpx`:版本与构建配置字符串、
  一遍编码(好质量、恒定质量)解码回来的 PSNR、实时速度 8、无损逐像素还原、单线程两次编码字节相同、四线程分块编码
  两线程解码。
- **compat.libwebm 1.0.0.32(新包)。** libwebm:WebM 项目的 WebM(Matroska)容器库,复用器 mkvmuxer 与解析器 mkvparser
  (BSD-3-Clause)。从 `libwebm-1.0.0.32` 标签归档构建上游 CMakeLists.txt 的 `webm` 目标:`common/file_util.cc`、
  `common/hdr_util.cc` 与 mkvmuxer、mkvparser 的源文件(不含默认关闭的新解析器 `webm_parser/`、MPEG-TS 工具、WebVTT
  与示例程序);无配置头、无生成文件。使用者 `#include <mkvmuxer/mkvmuxer.h>`、`<mkvparser/mkvparser.h>` 等。新增测试
  成员 `tests/examples/libwebm`:写一个 VP9 与 Opus 两条轨道的 WebM(BT.709 有限范围的色彩、OpusHead、编码延迟、
  关键帧、cues、时长)到内存与磁盘(逐字节相同),用 mkvparser 从内存与 MkvReader 读回每一帧的字节与时间;给定轨道
  UID 时两次复用字节相同(不给时 mkvmuxer 按当前时间随机生成)。
- **mcpplibs.mwrap.libwebp 1.5.0(新包)。** libwebp-m:以 C++23 模块(`import mcpplibs.mwrap.libwebp;`)使用
  compat.libwebp 1.5.0(BSD-3-Clause 与 Google 专利授权)。从固定版本的公开头文件生成,以 `export using` 导出:根模块
  `webp/types.h`、`decode.h`、`encode.h`、`mux_types.h` 的 23 个类型、59 个枚举值与 72 个函数,`mcpplibs.mwrap.libwebp.sharpyuv`
  (根模块重新导出),以及 `demux`/`mux` 特性下的 `mcpplibs.mwrap.libwebp.demux`(`WebPDemux*`、`WebPAnimDecoder*`)与
  `mcpplibs.mwrap.libwebp.mux`(`WebPMux*`、`WebPAnimEncoder*`),特性转发到 compat.libwebp 的同名特性。22 个
  `static inline` 函数(`WebPConfigInit`、`WebPPictureInit`、`WebPGetFeatures`、`WebPAnimEncoderNew`…)在
  `mcpplibs::mwrap::libwebp` 中以同名同签名适配;`mcpplibs.mwrap.libwebp.macros` 映射 ABI 版本、`WEBP_MAX_DIMENSION`、
  sharpyuv 版本与 `WEBP_ABI_IS_INCOMPATIBLE`/`SHARPYUV_MAKE_VERSION`。包装仓库 CI(Linux x86_64 GCC/LLVM、Linux arm64 GCC、
  macOS、Windows、wasm32-emscripten,dev 与 release)固定编码字节与解码像素的哈希,在所有目标上一致;一致性检查确认
  `examples/webpcodec` 的编码与解码结果与上游 makefile.unix 构建的 `cwebp`/`dwebp` 逐字节相同(76 项)。描述文件
  `pkgs/mwrap/libwebp.lua` 指向不可变的 `mwrap-1.5.0` 发布归档(暂无 CN 镜像)。新增测试成员 `tests/mwrap/libwebp-image`
  (开启 demux 与 mux:有损与无损 RGBA 往返含 alpha、高级 API 及固定哈希、动画逐帧编码与回放、错误路径),validate.yml 中
  验证已安装归档的默认 `image` 模板及其迁移后的许可文件。
- **mcpplibs.mwrap.pocketpy 2.2.0(新包)。** pocketpy-m:以 C++23 模块(`import mcpplibs.mwrap.pocketpy;`)使用
  compat.pocketpy 2.2.0(MIT)。从固定版本的 `<pocketpy.h>` 生成,以 `export using` 导出全部 29 个类型、91 个枚举值与
  246 个函数(上游全局名不变);`mcpplibs.mwrap.pocketpy.macros` 把 82 个宏中的 65 个映射为常量与函数(`PK_VERSION`、
  `PK_ENABLE_*`、`py_isint`…、`py_r0`…、`TypeError` 等为传给 `py_exception` 的可变参数模板,`py_callcfunc` 两种 NDEBUG
  状态各自正确),`PY_CHECK_ARGC`、`PY_CHECK_ARG_TYPE`、`py_arg` 留在 `<mwrap/pocketpy/macros.hpp>`。包装仓库 CI
  (Linux x86_64 GCC/LLVM、Linux arm64 GCC、macOS、Windows、wasm32-emscripten,dev 与 release)运行嵌入 API 测试,并在
  只用本模块写成的宿主上运行上游全部 92 个 `tests/*.py`(源码与编译成 `.pyc` 各一遍)。描述文件
  `pkgs/mwrap/pocketpy.lua` 指向不可变的 `mwrap-2.2.0` 发布归档(暂无 CN 镜像)。新增测试成员 `tests/mwrap/pocketpy-embed`
  (exec/eval 读回、遍历 dict、Python 调用 C 函数、错误消息与 VM 继续、同一 VM 中重复执行、watchdog,以及侧头文件与
  导入并用),validate.yml 中验证已安装归档的默认 `script` 模板及其迁移后的许可文件。
- **compat.pocketpy 2.2.0(新包)。** PocketPy 2:用 C11 写的小型可嵌入 Python 3.x 解释器(MIT,无依赖)。从标签归档
  构建 `src/**/*.c`(即上游 CMake 的 POCKETPY_SRC;`_generated.c` 已随源码提供,无需 prebuild.py)为静态库,
  按上游 CMake 的默认做法作为一个 unity 翻译单元编译(生成的 `pocketpy_unity.c` 按 CMake 的 GLOB_RECURSE 顺序包含 84 个
  源文件;源码依赖于此:NDEBUG 下 `PK_INLINE` 把头文件声明、其他文件调用的函数标为 `inline`,clang 在 MSVC ABI 下不输出
  其定义,逐个编译会在 Windows 上留下未定义符号),`-std=gnu11`。配置取 `pocketpy/config.h` 给未定义任何宏的使用者
  的取值(即使用者的 `<pocketpy.h>` 所见):`PK_ENABLE_OS=1`、`PK_ENABLE_THREADS=0`(CMake 打开它只在其 unity 构建下
  能编译:`time.c` 未包含声明 `c11_thrd__yield` 的头文件)、`PK_ENABLE_DLL=0`;另打开两项上游选项:
  `PK_ENABLE_DETERMINISM=1` 与 `-ffp-contract=off`(同 CMake,浮点结果跨平台一致)、`PK_ENABLE_WATCHDOG=1`
  (`py_watchdog_begin`/`py_watchdog_end` 在头文件中总是声明,只在打开时才有定义)。NDEBUG 随构建配置(release
  定义),库与使用者一致。`install()` 带匹配计数地应用上游 2.2.0 之后的修复 de8351ed:异常对象记录的回溯帧中只有
  调试器才填写的 `locals`/`globals` 未初始化,而垃圾回收无条件标记它们,异常对象存活时回收会读到未初始化内存并可能崩溃
  (上游自己的 `tests/901_array2d_extra1.py` 按 build.sh 构建即崩溃);修复将二者置为 nil。Linux 链接 `-lm`,Windows 链接 `ws2_32` 并定义 `_CRT_SECURE_NO_WARNINGS`。Linux、macOS、
  Windows 与 `wasm32-emscripten` 使用同一组源文件与参数。使用者 `#include <pocketpy.h>`。url 为上游标签归档(暂无
  CN 镜像);声明 `extensions.autoupdate`(`v${version}` 标签)。新增测试成员 `tests/examples/pocketpy`:版本与配置、
  exec/eval 与 int/float/str/bool 读回、dict 与 list 的遍历、绑定的 C 函数及其参数检查、语法错误/运行时错误/
  抛出/无限递归均返回 false 并带消息且 VM 可继续、异常对象跨多次垃圾回收存活、watchdog 结束死循环、json/math/collections、确定性浮点值、
  同一 VM 中重复执行、第二个 VM 与 `py_resetvm`。
- **mcpplibs.os 0.2.2。** 新增 `wasm32-emscripten` 目标:基于 Emscripten 的 C 库与 openkal-emscripten 0.6.0 的 wasm
  模块,在 node 或页面中运行;新增 `platform::emscripten`、`architecture::wasm32` 与 `is_emscripten`,不定义平台模块。
  openkal-emscripten 没有 `openkal.process`,启动程序的调用在链接时失败并给出 openkal 符号名;`interrupt` 报告不会收到
  结束请求。修正(所有目标):`fs::read` 不再经栈上 64 KiB 数组读取(它占满了 wasm 模块的默认栈);`stamp_of` 与
  `identity_of` 同时请求节点种类,不再把已有文件报告为不存在。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res/os`
  镜像,sha256 一致。测试成员 `os` 移到 0.2.2。
- **mcpplibs.openkal-emscripten 0.6.0。** 按 openkal 0.17.1 实现其提供的十二个接口,使依赖 openkal 0.17 的
  mcpplibs.os 能在 `wasm32-emscripten` 上解析与链接。`kal_env_image` 为 node 所给的脚本(页面中为 `kal_err_not_found`),
  `kal_env_loader` 为 `kal_err_not_found`,`kal_env_system` 为 `emscripten`;`kal_fs_rename_flags` 中
  `KAL_RENAME_NO_REPLACE` 为 `kal_err_not_supported`(C 库没有不替换的原子改名),声明 `KAL_FS_PROP_REMOVE_OPEN`
  (在 MEMFS 上测得);`kal_net_listen_at`/`kal_net_connect_at` 为 `kal_err_not_supported`。修正:C 库对其自身终端设备
  即使在管道下也回答 `isatty` 为 1,现在由宿主(node 的 `tty.isatty`)判断标准流是否为终端,终端设置
  `KAL_TERM_SEQUENCES`。一致性(emsdk 6.0.9、node 26.7.0):终端下 109 成立、0 不成立、14 未观察;管道下 97、0、15。
  GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res/openkal-emscripten` 镜像,sha256 一致。测试成员 `openkal` 的
  wasm32 依赖移到 0.6.0。
- **mcpplibs.os 0.2.1。** 在程序自己的 C 库的两种安排下构建并通过测试:系统自己的 C 库,以及位于系统自身三元组上的
  openkal-musl 与 openkal-llvm-runtime(mcpp docs/24)。机器、内存、卷的种类与两项交换在 Linux 与 macOS 上经内核调用
  得到,Windows 上以 32 位 DWORD 与 UTF-16 WCHAR 声明 kernel32 的名字,均不经 C 库;标准输出的转向与 SIGPIPE 在进程
  保存它们的地方修改。mcpp-language-server 的操作系统层进入 os(有界运行、线程、环境赋值、有界读取、规范名)。
  ok image 的 C 库、C++ 运行时与加载器取自其平台(openkal-platform,mcpp 2026.10.27.1 为 `<arch>-openkal` 选择),
  包不再声明它们。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res/os` 镜像,sha256 一致。测试成员 `os` 移到 0.2.1。
- **mcpplibs.mwrap.dr_libs 2026.03.03(新包)。** dr_libs-m:以 C++23 模块(`import mcpplibs.mwrap.dr_libs;`)使用
  compat.dr_libs 2026.03.03(dr_wav 0.14.5、dr_flac 0.13.3、dr_mp3 0.7.3)。每个头文件各一个模块且可单独导入:
  `mcpplibs.mwrap.dr_libs.wav`(42 个类型、48 个枚举值、94 个函数)、`.flac`(32、6、31)、`.mp3`(28、8、29),全部以
  `export using` 导出上游全局名;每个枚举都由 typedef 命名,枚举值按原样导出。`mcpplibs.mwrap.dr_libs.macros` 把 171 个
  对象式宏映射为其自身类型的常量;`*_API` 等属性、字符串化宏与 dr_flac 的平台检测宏共 28 个留在
  `<mwrap/dr_libs/macros.hpp>`。包装仓库的 CI(Linux x86_64 GCC/LLVM、Linux arm64、macOS、Windows)逐样本核对 FLAC
  解码、按 LAME 标签的无缝长度解码 MP3、在各容器中往返 WAV,并与 compat.miniaudio 链接在同一程序中解码出相同样本。
  GLOBAL 为 `mwrap-2026.03.03` 发布资产,CN 为 GitCode `mcpp-res/mwrap-dr_libs` 镜像,sha256 一致。新增测试成员
  `tests/mwrap/dr_libs-audio` 与已安装模板及其许可文件的部署检查。
- **compat.dr_libs 2026.03.03(新包)。** dr_libs:单文件的 WAV/AIFF、FLAC 与 MP3 解码器(以及 WAV 编码器),C 实现,
  无依赖,许可为 MIT-0 或 Unlicense 二选一。上游按头文件分别打标签(`wav-*`、`flac-*`、`mp3-*`),没有同时覆盖三者的标签;
  本包固定 `wav-0.14.5` 的提交 `fa931f3`(2026-03-03)的归档,其中 `dr_flac.h`、`dr_mp3.h` 与 `flac-0.13.3`、`mp3-0.7.3`
  标签逐字节相同,即 dr_wav 0.14.5、dr_flac 0.13.3、dr_mp3 0.7.3 三者均为已发布版本的最新提交;版本号取提交日期(同
  compat.nanosvg)。一个生成的实现编译单元同时定义 `DR_WAV_IMPLEMENTATION`、`DR_FLAC_IMPLEMENTATION`、
  `DR_MP3_IMPLEMENTATION`,构建为一个静态库;使用者 `#include <dr_wav.h>`(`<dr_flac.h>`、`<dr_mp3.h>`)并链接,不要再定义
  这些宏。上游默认配置(stdio 与转换接口保留,SIMD 由编译器预定义宏决定)。miniaudio 内嵌的是改名的副本(`ma_dr_*`),
  两者可在同一程序中共存。GLOBAL 为 GitHub 提交归档,CN 为 GitCode `mcpp-res/dr_libs` 镜像,sha256 一致。新增测试成员
  `tests/examples/dr_libs`(三平台):WAV(RIFF、Wave64、IEEE float、mu-law)往返、FLAC 按 STREAMINFO 的 MD5 逐样本无损解码与
  定位、MP3 按 LAME 标签的无缝长度解码。
- **mcpplibs.mwrap.opus 1.6.1(新包)。** opus-m:以 C++23 模块(`import mcpplibs.mwrap.opus;`)使用 compat.opus 1.6.1、
  compat.opusfile 0.12 与 compat.ogg 1.3.6。`mcpplibs.mwrap.opus` 导出 libopus 的 13 个类型与 87 个函数,并重新导出
  `.file`(opusfile:10 个类型、54 个函数;不导出未构建的 libopusurl 的 9 个声明)、`.ogg`(libogg:12 个类型、71 个函数)
  与 `.macros`(115 个整数常量、6 个类型别名、54 个 CTL 宏映射为返回带类型 `ctl_request` 的 constexpr 函数,7 个 `*_ctl`
  函数各有接受它的重载,`opus_encoder_ctl(enc, OPUS_SET_BITRATE(64000))` 写法不变);属性、版本测试与 CTL 参数检查等
  22 个宏留在 `<mwrap/opus/macros.hpp>`。包装仓库的 CI(Linux x86_64 GCC/LLVM、Linux arm64、macOS、Windows)经由模块
  解码 RFC 8251 的 12 个测试向量(5 种采样率、单声道与立体声,共 120 次,逐包核对区间解码器最终状态,并以 libopus 的
  `opus_compare` 对照参考输出),0 失败;212 个导出函数全部可链接。GLOBAL 为 `mwrap-1.6.1` 发布资产,CN 为 GitCode
  `mcpp-res/mwrap-opus` 镜像,sha256 一致。新增测试成员 `tests/mwrap/opus-ogg` 与已安装模板及其许可文件的部署检查。
- **compat.ogg 1.3.6、compat.opus 1.6.1、compat.opusfile 0.12(新包)。** Opus 音频的三个 Xiph.Org 库,均为
  BSD-3-Clause,均以上游发布 tarball 从源码构建为静态库。compat.ogg:Ogg 容器的分页与位打包(`src/framing.c`、
  `src/bitwise.c`),`<ogg/config_types.h>` 按上游 CMake 的结果由 `generated_files` 生成(int16_t…uint64_t)。
  compat.opus:Opus 编解码器(RFC 6716)的编码器与解码器、multistream、ambisonics projection 与 repacketizer;
  上游默认的浮点构建(源文件取自 `celt_sources.mk` / `silk_sources.mk` / `opus_sources.mk`),deep PLC、DRED、
  OSCE 与 QEXT 关闭(上游默认),纯 C、不启用 SIMD 内建函数与运行时 CPU 检测(x86 内建函数需要逐文件 `-m` 标志);
  生成的 `config.h`(`OPUS_BUILD`、`PACKAGE_VERSION "1.6.1"`、`VAR_ARRAYS`、`ENABLE_HARDENING`)与内部头文件目录
  是私有包含目录,使用者只看到 `include/`(`#include <opus.h>`);Linux/macOS 以 `-fvisibility=hidden` 编译,
  与上游 configure 一致。compat.opusfile:Ogg Opus 文件(RFC 7845)的解码与精确定位,依赖 compat.ogg 与
  compat.opus;只构建 libopusfile(不含需要 OpenSSL 的 libopusurl / HTTP)。GLOBAL 为上游发布资产
  (opus 为 downloads.xiph.org,GitHub 无 1.6.1 发布;ogg 与 opusfile 为 GitHub 发布资产),CN 为 GitCode
  `mcpp-res/opus`、`mcpp-res/ogg`、`mcpp-res/opusfile` 镜像,sha256 一致;声明 `extensions.autoupdate`(`v${version}`
  标签)。新增测试成员 `tests/examples/opus`(三平台):CELT 与 SILK 往返(信噪比)、包解析、5.1 multistream、
  ambisonics、repacketizer,以 libogg 生成的 Ogg Opus 流经 opusfile 读取(OpusHead、OpusTags、精确长度、定位)。
- **mcpplibs.mwrap.box2d 3.2.0(新包)。** box2d-m:以 C++23 模块(`import mcpplibs.mwrap.box2d;`)使用
  compat.box2d 3.2.0。按上游全局名导出已安装头文件的 110 个类型、3 个不透明结构体、176 个枚举值、506 个 `B2_API` 函数、
  91 个内联函数、8 个 C++ 向量运算符与 `b2_lengthUnitsPerMeter`;头文件的 13 个 `static const` 对象(内部链接)以同类型、
  同初值的常量置于 `mcpplibs::mwrap::box2d`。`mcpplibs.mwrap.box2d.macros` 把 20 个宏映射为常量、5 个读取长度单位的宏
  映射为函数(`B2_LINEAR_SLOP()`)、3 个 id 宏映射为 constexpr 函数;声明说明符、初始化器语法与断言留在
  `<mwrap/box2d/macros.hpp>`。包装仓库的 CI(Linux x86_64 GCC/LLVM、Linux arm64 GCC/LLVM、macOS、Windows、
  wasm32-emscripten)在 dev 与 release 下运行确定性场景:上游的 falling hinges(第 299 步、哈希 0x465F3DF4)与
  被撞倒的 20 层金字塔(600 步,哈希 0x790D7C28),1–8 个 worker、用户任务系统、SSE2 回退,各行逐位一致。
  GLOBAL 为 `mwrap-3.2.0` 发布资产,CN 为 GitCode `mcpp-res/mwrap-box2d` 镜像,sha256 一致。新增测试成员
  `tests/mwrap/box2d-physics` 与已安装模板及其许可文件的部署检查。
- **compat.box2d 3.2.0(新包)。** Box2D v3:游戏用 2D 刚体物理引擎(C17,MIT,无依赖)。按上游 CMake 的做法从标签归档
  构建 `src/*.c` 为静态库:`-std=gnu17`、`-ffp-contract=off`(上游为跨平台确定性对每个 GCC/Clang 设置,禁止乘加收缩为
  FMA)、上游默认的 SIMD 选择(x86_64 为 SSE2,并在运行时按 cpuid 分派 AVX2 求解器;arm64 为 Neon)、unix 上
  `-fPIC -fvisibility=hidden`,Linux 链接 `-lm -lpthread`;Emscripten 目标加上游同样的 `-msimd128 -msse2`(`target_cfg`)。
  不定义 BOX2D_VALIDATE / BOX2D_DOUBLE_PRECISION / BOX2D_PROFILE(与上游作为依赖使用时相同)。使用者 `#include <box2d/box2d.h>`。
  GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致;声明 `extensions.autoupdate`(`v${version}` 标签)。
  新增测试成员 `tests/examples/box2d`(三平台):版本、下落与休眠、接触与移动事件、射线与凸包,以及上游的确定性场景
  falling hinges(第 299 步全部休眠、变换哈希 0x465F3DF4,1 个与 4 个 worker、SSE2 回退路径)。
- **mcpplibs.mwrap.miniaudio 0.11.25(新包)。** miniaudio-m:以 C++23 模块(`import mcpplibs.mwrap.miniaudio;`)使用
  compat.miniaudio 0.11.25(MIT-0 或 Unlicense)。导出 `miniaudio.h` API 部分的全部 266 个类型与结构体标签、368 个枚举值与
  931 个 `MA_API` 函数(上游全局名不变),每个声明位于头文件声明它的同一预处理条件下;三个 `static MA_INLINE` 辅助函数在
  `mcpplibs::mwrap::miniaudio` 中适配;`mcpplibs.mwrap.miniaudio.macros` 把 27 个数值宏映射为常量,并把兼容名字
  (`ma_resource_manager_job*`)映射为类型别名与函数引用;属性、字符串化与平台/后端测试宏留在 `<mwrap/miniaudio/macros.hpp>`。
  包装仓库的 CI(Linux x86_64 GCC/LLVM、Linux arm64、macOS、Windows,以及 Web:wasm32-emscripten,node 下运行测试)
  在每个目标上依编译器自身的预处理审计导出。GLOBAL 为 `mwrap-0.11.25` 发布资产,CN 为 GitCode `mcpp-res/mwrap-miniaudio`
  镜像,sha256 一致。新增测试成员 `tests/mwrap/miniaudio-engine` 与已安装模板及其许可文件的部署检查。
- **mcpplibs.mwrap.sheenbidi 3.0.0(新包)。** sheenbidi-m:以 C++23 模块(`import mcpplibs.mwrap.sheenbidi;`)
  使用 compat.sheenbidi 3.0.0。导出已安装头文件的全部类型、结构体标签与 51 个 `SB_PUBLIC` 函数(上游全局名不变);
  `mcpplibs.mwrap.sheenbidi.macros` 把宏映射为常量与 constexpr 函数,并把无名枚举的 236 个枚举值映射为其 typedef
  类型的常量;`SB_PUBLIC`、`SB_DEPRECATED` 与 `extern "C"` 括号留在 `<mwrap/sheenbidi/macros.hpp>`。包装仓库的 CI
  (Linux x86_64 GCC/LLVM、Linux arm64、macOS、Windows)运行 Unicode 17.0.0 的 BidiTest.txt(770,241 例)与
  BidiCharacterTest.txt(91,707 例),0 错误。GLOBAL 为 `mwrap-3.0.0` 发布资产,CN 为 GitCode `mcpp-res/mwrap-sheenbidi`
  镜像,sha256 一致。新增测试成员 `tests/mwrap/sheenbidi-bidi` 与已安装模板及其许可文件的部署检查。
- **compat.sheenbidi 3.0.0(新包)。** SheenBidi:Unicode 双向算法(UAX #9)的 C 实现,Apache-2.0,无依赖;
  3.0.0 实现 Unicode 17.0.0,通过该版本的 BidiTest.txt 与 BidiCharacterTest.txt 全部用例。以上游的单一编译单元
  `Source/SheenBidi.c`(`SB_CONFIG_UNITY`)从源码构建为静态库,只导出公共头文件的 51 个 `SB*` 入口;使用者的包含路径
  只有 `Headers`(`#include <SheenBidi/SheenBidi.h>`),内部头文件所在的 `Source` 是私有包含目录。未定义
  `SB_CONFIG_EXPERIMENTAL_TEXT_API`(上游默认,实验性的 SBText 接口不编译)。是 compat.fribidi(LGPL-2.1-or-later)
  的宽松许可替代,可静态链接。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致;
  声明 `extensions.autoupdate`(`v${version}` 标签)。新增测试成员 `tests/examples/sheenbidi`(三平台)。
- **openlifa.openmui 0.3.0。** OpenLifa 标准 openmui 的规范:registry、C ABI(`include/openmui.h`,
  在使用者的包含路径上)和声明其值类型的 C++ 模块 `openmui.spec`(语义树节点及其一致性检查、actor、
  信封、Core 组件契约)。actor、效果、授权与信封采用 openas 0.2。只依赖标准库(头文件为 C99);代码
  Apache-2.0,规范文本 CC BY-SA 4.0。GLOBAL 为 GitHub 标签归档。新增测试成员 `tests/examples/openlifa.openmui`。
- **openlifa.openas 0.2.0。** OpenLifa 标准 openas 的规范与声明它的 C++ 模块(`openas`、
  `openas.conformance`):actor 及其委托链的文本形式、动词的效果等级、系统上限之下的授权与单个请求的决定、
  运行信封的记录种类、退出码与错误码,以及动词描述、actor 与授权的一致性检查。只依赖标准库;代码 Apache-2.0,
  规范文本 CC BY-SA 4.0。GLOBAL 为 GitHub 标签归档。新增测试成员 `tests/examples/openlifa.openas`。
- **`gcc.libstdcxx` 16.1.0.1。** 向 llvm 构建提供 `mcpp:c++-abi=libstdc++`:安装时链接
  `xim:gcc` 16.1.0 载荷的头文件与运行库目录并写出自身清单(`std-module` 为 `bits/std.cc`),
  clang 据此以 libstdc++ 编译、`import std` 与链接(需要 mcpp 2026.10.26.1,SPEC-002 §7)。
  新增测试成员 `tests/examples/libstdcxx-llvm`。
- **openkal 0.17.1 及其实现 openkal-linux 0.18.1、openkal-macos 0.15.1、openkal-windows 0.13.1。**
  openkal 增加 `KAL_SPAWN_ONE_STRING` / `KAL_PROCESS_PROP_ONE_STRING`:接收单个字符串的系统(Windows)上,
  程序名之后的参数按原样连接,供以自身语法读取命令的命令解释器使用;接收参数向量的系统拒绝该标志。
  openkal-windows 实现它;openkal-linux 与 openkal-macos 把 SIGHUP 纳入结束请求;openkal-linux 以绝对名
  启动需要解释器的程序(`#!` 脚本的 `$0` 不再是 `/dev/fd/<n>`);openkal-macos 把 EBADARCH 与
  EBADMACHO 译为 `kal_err_not_program`。测试成员 `openkal` 移到这些版本,并观察单字符串标志在
  接收向量的系统上被拒绝。GLOBAL 为 GitHub 标签归档,CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal-linux 0.18.2、openkal-musl 0.22.1、openkal-llvm-runtime 0.16.1。** openkal-linux 的结束请求
  处理器以私有 futex 唤醒结束字(与 `kal_task_wait` 的等待一致),等待结束字的执行上下文由此被请求唤醒;
  此前共享唤醒到达不了私有等待,以等待结束请求结束的程序在请求后仍不结束。openkal-musl 与
  openkal-llvm-runtime 移到 openkal 0.17.1 这一轮:openkal 系列按精确版本固定,一个同时含 mcpplibs.os 0.2.0
  与 openkal-musl 0.22.0 的 ok image 图会出现两个 openkal。测试成员 `openkal`、`openkal-musl` 随之移动。
- **openkal-windows 0.13.2、openkal-musl 0.22.2、openkal-llvm-runtime 0.16.2。** openkal-windows 的有界等待
  按进程字的种类取得句柄:以有界生命期启动的程序由其记录命名,此前对它的每次有界等待都失败,
  调用方的时限(mcpp 的 `[hooks] timeout_seconds`)在 Windows 上不起作用。openkal-musl 与
  openkal-llvm-runtime 随之移动;测试成员 `openkal`、`openkal-musl` 随之移动。
- **openkal-windows 0.13.3。** 环境表在首次查询时于一把锁下填写一次,两个执行上下文同时首次查询时
  都读到已填写的表;此前其中一个可能读到空表,把已设置的变量(`PATH`)报为不存在。管道的有界读以
  性能计数器计量时限,此前把每次 1 ms 的睡眠计为 1 ms,而默认计时器下一次睡眠持续约 15.6 ms,
  100 ms 的时限约等待 1.5 s。测试成员 `openkal` 随之移动。
- **openkal-run、openkal-tools、openkal-ld 0.1.1,openkal-musl 0.22.3,openkal-llvm-runtime 0.16.3。**
  openkal-image 的三个包移到 openkal 0.17.1 这一轮:okrun 把 ok image 导入的名字绑定到 openkal-linux 0.18.2、
  openkal-macos 0.15.1 与 openkal-windows 0.13.3,以 `KAL_SPAWN_ONE_STRING` 启动命令解释器的 image 在 okrun
  下得到该标志的语义;三个包仍为同一版本、同一归档。openkal-musl 随 openkal-windows 0.13.3 与 openkal-ld 0.1.1
  移动,openkal-llvm-runtime 随 openkal-musl 移动。测试成员 `openkal`、`openkal-musl`、`openkal-tools` 随之移动。
- **openkal-platform 0.17.2。** 通用包(`universal = true`:一个包含两个架构的映像、启动器,自包含时按系统带上运行器);
  `okb` 包格式(平台插件经 mcpp.plugins.platform 0.20.0 运行 `okld bundle --package`);载体作为包的运行器、
  并能从内存运行一个映像 zip(单文件);`-ffunction-sections -fdata-sections` 与 `--icf=safe`;版本组移到
  openkal-image 0.1.3、openkal-musl 0.22.5、openkal-llvm-runtime 0.16.5。GLOBAL 与 CN 的 sha256 一致。
- **mcpp.plugins 0.20.0。** 新特性 `plugins-platform`(模块 `mcpp.plugins.platform`):平台插件与包格式提供者的
  `provide_format`(声明格式,并在请求该格式的一遍中由暂存包的 `mcpp-package.json` 生成 artifact action),以及平台的
  链接、产物命名、封装与运行主机的带检查的写法(mcpp SPEC-013 协议 17);`mcpp::plugins::package` 读取暂存包的
  `mcpp-package.json`(SPEC-014 §4.5)。SYCL 构建只有一个 C++ 运行时(libstdc++)。需要 mcpp 2026.10.27.1;
  `latest` 仍指向 0.19.1,随 mcpp 2026.10.27.1 发布移动。
- **openkal-platform 0.17.1(新包)。** ok 映像目标 `x86_64-openkal`、`aarch64-openkal` 的平台包(mcpp SPEC-013):
  工具链 llvm@23.1.3,C 库 openkal-musl 0.22.3,C++ 与编译器运行时 openkal-llvm-runtime 0.16.3,工具 okld、okrun
  (openkal-tools 0.1.1),编译与链接约定、封装、命名、运行器、载体,宿主组合与 openkal 0.17.1 的版本组。
  mcpp 2026.10.27.1 的目标表为这两个目标选用它,工程不再声明运行时与工具。GLOBAL 为 GitHub 标签归档,
  CN 为 GitCode `mcpp-res` 镜像,sha256 两处一致。
- **openkal 0.17.2 这一轮:openkal-ld、openkal-run、openkal-tools 0.1.2,新包 openkal-bind 0.1.2,
  openkal-musl 0.22.4,openkal-llvm-runtime 0.16.4。** openkal-image 0.1.2 定义 okb v1(`docs/okb.md`):
  一个 ZIP 归档,映像以 stored 存放、数据起点按 64 KiB 对齐,`okb.json` 给出各架构的目录、入口与每个成员的
  sha256,`okb.sig` 对清单签名;`okld bundle` / `okld bundle check` 写出并校验它,okrun 运行它;libokrun
  增加 `okrun_run_okb_bytes`、`okrun_run_images`(从内存运行,不写盘)与 `okrun_open_library` /
  `okrun_symbol` / `okrun_close`。openkal-bind 是构建插件(模块 `mcpp.mcpplibs.openkal_bind`,
  `docs/bind.md`):以 `.okso` 加 C 头文件发布的库,在 Linux、macOS、Windows 上经它生成的绑定调用,
  边界(`long`、`wchar_t`、变参、无原型的回调、未导出的函数)在构建时拒绝。四个包同一标签、同一归档。
  openkal-musl 0.22.4 的 `renameat2` 按标志的含义执行或拒绝(`RENAME_NOREPLACE` 为
  `kal_fs_rename_flags`,`RENAME_EXCHANGE` 与其余标志为 `EINVAL`);此前不读标志,交换会丢失第二个文件。
  openkal-llvm-runtime 随 openkal-musl 移动。新增测试成员 `openkal-bind`(在构建程序中构建一个映像并经
  插件绑定,测试经绑定调用映像、映像回调测试程序);`openkal`、`openkal-musl`、`openkal-tools` 随之移动。
- **openkal-ld、openkal-run、openkal-tools、openkal-bind 0.1.3,openkal-musl 0.22.5,openkal-llvm-runtime 0.16.5。**
  `okld bundle <out.okb> --package <树>` 由 mcpp 暂存的通用包写出 okb:读取 `mcpp-package.json`(mcpp SPEC-014 §4.5),
  角色为 `image` 的文件按 `lib/<arch>/` 成为成员,各自的架构与 sha256 被核对,入口取 `launch.entry`;这是
  openkal-platform 的 `okb` 包格式的动作。openkal-musl 随 openkal-ld 0.1.3 移动,openkal-llvm-runtime 随
  openkal-musl 移动。测试成员 `openkal`、`openkal-bind`、`openkal-musl`、`openkal-tools` 随之移动。
- **mcpplibs.os 0.2.0。** mcpp 的操作系统层所承载的内容进入 os:`exec`(本进程成为另一个程序)、
  一个管道按写入顺序承载输出与错误输出、追加写与持久化、卷的容量、`place` 与 `exchange`、属主、
  处理器数与可用内存、有界读取输入、发往错误流的输出、保留中断的原始模式,以及 Windows 的事实。
  基于 openkal 0.17.1(openkal-linux 0.18.2、openkal-macos 0.15.1、openkal-windows 0.13.3);ok image
  形态基于 openkal-llvm-runtime 0.16.3 与 openkal-tools 0.1.1。测试成员 `os` 移到 0.2.0,并观察两个输出
  经一个管道按序到达。

### Changed

- CI and compatibility measurements use mcpp 2026.11.3.1. The hosted platform member selects openkal-platform 0.23.3. The index client floor and compatibility runtime baseline are unchanged.

- **compat.miniaudio 0.11.25 以 `gnu11` 编译(可构建到 wasm32-emscripten)。** Emscripten 上 miniaudio 的 Web Audio
  后端经 `EM_ASM` 内联 JavaScript,Emscripten 在严格的 `-std=c*` 模式下拒绝 `EM_ASM`(上游 miniaudio.h §2.6:
  不能使用 `-std=c*`),原来的 `c_standard = "c11"` 使 `mcpp build --target wasm32-emscripten` 编译失败;改为
  `gnu11` 后构建并在 node 下运行,启用的后端为 Web Audio 与 Custom(上游在 Emscripten 上不构建需要后台线程的 Null 后端)。
  其他平台不受影响(上游 CMake 不设标准,GCC/Clang 默认即 GNU 方言);归档与 sha256 不变,仍为同一版本。
- **同一归档的包由点名其中一个的成员一并构建。** 候选矩阵要求每个新增版本有直接点名它的测试成员;
  openkal-image 的 openkal-ld、openkal-run 与 openkal-tools 同一标签、同一归档,彼此以 `path` 依赖到达,
  成员 `openkal-tools` 构建 openkal-tools 时即从同一字节构建另两个。`tests/autoupdate/ci.py` 的 matrix
  对没有直接成员的包,查找本次计划中归档 URL 完全相同且有直接成员的同胞包,由该同胞的任务覆盖;
  不同归档的包仍报 `no candidate consumer`。
- **CI 按包身份选择受影响的成员。** `validate.yml` 的 select 曾在成员清单中查找描述符短名的
  子串:`pkgs/o/os.lua` 选中 205 个成员中的 113 个(`boost-*`、`macos`、`cfg(os = ...)`、
  注释里的 `exists`),而经 asio、curl 依赖 `compat.openssl` 的成员一个也未选中。
  `tests/select_members.py` 以 mcpp 的规则读取成员声明的 `(namespace, name)`,沿描述符的
  `deps` 与包归档内清单(按 tag 读 raw.githubusercontent.com;release 资产则读归档本身,
  并经 `path` 依赖到达同一归档的其他清单)陈述的依赖求传递闭包,选出依赖图含被修改身份的成员。
  归档以 sha256 固定,已读结果由 `actions/cache` 保存。读不到的清单记为警告,由每周全量运行覆盖。
- **`compat.sycl-runtime` 在 Linux 上要求 `mcpp:c++-abi=libstdc++`。** `libsycl.so` 在 libstdc++
  上抛出 `sycl::exception`,而一个进程中的两套 C++ 运行时之间带类型的 `catch` 不会匹配
  (mcpp-community/mcpp#838)。gcc 工具链,或 llvm 加 `gcc.libstdcxx`,满足该要求;其他构建
  在编译前被拒绝。测试成员 `sycl-runtime` 在 Linux 上陈述 gcc。
- **`mpusz.mp-units` 要求 `mcpp:compiler=llvm`**(原为 `mcpp:c++-abi=libc++`):约束来自 GCC 16.1
  的模块缺陷,是编译器而不是 C++ 库。**`compat.glfw`** 以 `requires = { "mcpp:c-abi=glibc" }`
  取代能力 `abi:glibc`。

- **`openkal-macos` 0.14.1、`openkal-musl` 0.21.1、`openkal-llvm-runtime` 0.15.6。** macOS 上
  经 `fork` 复制的程序此前不能启动线程(`pthread_create` 返回 `EAGAIN`,
  mcpplibs/openkal-musl#55):`kal_space_start` 只调用复制原语,而该系统的 `fork` 在原语前后
  由系统库各部分加锁并在副本中更新自身状态。0.14.1 按系统库自身的顺序调用这些导出的部分;
  0.21.1 与 0.15.6 移动锁定版本。两个 openkal 测试成员随之移动。GLOBAL/CN 与 sha256 的取法同上。
- **`openkal` 0.16.0 及随之移动的七个包。** 规范新增 `kal_task_start_sized`(栈大小的下限,
  给不出时为 `kal_err_no_memory`)与 `KAL_TERM_PASS_INPUT`(环境不改写所输入的字节),
  并补述关闭目录即结束其未读完的枚举。`openkal-linux` 0.17.0、`openkal-macos` 0.14.0、
  `openkal-windows` 0.12.0、`openkal-emscripten` 0.5.0 实现三者;`openkal-opensbi` 0.8.3
  只移动规范的锁定版本;`openkal-musl` 0.21.0 让线程得到所请求的栈并在 raw 模式下区分
  回车与 Ctrl+J;`openkal-llvm-runtime` 0.15.5 移动 C 库的锁定版本。GLOBAL 为上游 tag 归档,
  CN 为逐字节相同的 gitcode 资源,均按记录的 sha256 核对。
  新增两个测试成员:`tests/examples/openkal`(规范在三平台、各实现在自身平台,以及新声明的 C
  层行为)与 `tests/examples/openkal-musl`(三份报告的原始程序,Linux)。
- **`compat.httplib` 0.62.0。** 在 `0.53.1` 之外新增版本键(旧键保留)。仍是纯头文件 Form B:
  归档根目录仍只有一份 `httplib.h`(747,115 → 846,648 字节,增量是 SSE 客户端、WebSocket
  辅助与加固,全部落在头内,不引入 define、源文件或链接依赖),描述符的内联构建无需改动。
  上游 CMake 的 `option()` 集合与 `target_link_libraries` 在 0.53.1→0.62.0 之间逐项相同
  (两版实测 diff),三平台 ldflags 照旧。0.62.0 上游认识 wolfSSL/MbedTLS 后端,但本索引
  没有对应的 compat 包,`tls` 仍只接 OpenSSL,不新增 feature。实测(Windows / mcpp
  2026.10.11.1 / LLVM 23.1.3 + MSVC 14.44):`mcpp xpkg parse` OK;`httplib`、`httplib-zlib`、
  `httplib-brotli`、`httplib-no-exceptions` 各 1 passed。`httplib-tls` 与 `httplib-zstd`
  在本机都止步于依赖安装、未编到本包:`compat.openssl` 3.5.1 的 Windows 安装钩子需要带
  `Locale::Maketext::Simple` 的 Perl,而本机没有 Perl;`compat.zstd` 1.5.7 的上游 tag 归档含
  符号链接 `tests/cli-tests/bin/unzstd -> zstd`,Windows 上 xlings 无法创建。两项都与本次
  改版无关,交 CI 裁决。六个测试成员同步改到 0.62.0。
- **`compat.wolfssl` 5.9.4。** wolfSSL(TLS/crypto)以 C 源码 compat 形态收录,上游最新稳定
  tag 为 `v5.9.4-stable`。上游的 autotools/CMake 都会在编译前生成 `wolfssl/options.h`,而内联
  描述符无法运行 configure,因此把该步骤的两项输出原样带入:`sources` 逐条抄自上游 CMake 默认
  的 `generate_lib_src_list()`(5.9.4 的 `src/ssl_*.c`、`src/bio.c`、`src/x509*.c`、
  `src/pk*.c`、`src/conf.c` 由 `src/ssl.c` `#include`,故不单列;`wolfcrypt/src/{evp,
  evp_pk,asn_tsp,asm,ecc_fp}.c` 同理);`generated_files` 写入
  `mcpp_generated/wolfssl/options.h`,即 CMake 默认选项生成的配置头,平台探测改写为
  `_WIN32`/`__linux__`/`__SIZEOF_INT128__`/x86_64/aarch64 分支。描述符通过 `cflags` 与
  default-implied feature 同时下发 `WOLFSSL_USE_OPTIONS_H`,库与消费者编译同一份配置,
  结构体布局和功能集不会分叉。默认功能集:TLS 1.3/1.2、AES-GCM、ChaCha20-Poly1305、ECC、
  DH、RSA-PSS、SHA-2/3/SHAKE、ML-KEM,并保留 CMake 的加固默认值(`NO_OLD_TLS`/`NO_DES3`/
  `NO_RC4`/`NO_MD5`/`NO_MD4`/`NO_DSA`/`NO_PSK`);Curve25519/Ed25519 与系统 CA 读取在
  CMake 默认配置里本就关闭,本包保持一致。CN 镜像尚未发布到 `mcpp-res`,按先例用纯字符串
  url 回退 GLOBAL。实测(Windows / mcpp 2026.10.17.1 / LLVM):
  `mcpp xpkg parse --all-os pkgs/c/compat.wolfssl.lua` 三平台 `parse OK`(38 sources,
  2 include dirs,1 generated file);冷 `mcpp test -p wolfssl` →
  `test result ok. 1 passed; 0 failed`(头文件版本串、SHA-256 KAT、AES-256-GCM 往返及
  坏 tag 拒绝、RNG、P-256 密钥导出)。新增成员 `tests/examples/wolfssl`;linux/macOS
  两腿交 CI 裁决。

- **`compat.soci` 4.1.4。** SOCI(C++ 数据库访问层)以 C++ 源码 compat 形态收录:上游 `src/core`
  的 22 个 TU 与 sqlite3 后端的 10 个 TU 编入**同一个 lib** —— 上游 CMake 把它们拆成
  `soci_core`/`soci_sqlite3` 两个库,但 mcpp 的 `sources` 是每包一张表,且没有后端的 core 连
  `session` 都开不了,所以拍平。两处"上游归档里没有、必须补"的东西:`3rdparty/sqlite3` 是**空的
  git submodule**,由 `compat.sqlite3` 3.45.3 的依赖边替代(与 `compat.sqlitecpp` 同构);
  SOCI 4.1 起 core 与后端共 12 个 TU 无条件 `#include <fmt/format.h>`,依赖刚落的 `compat.fmt`
  12.2.0 —— **必须是普通形态,且这是实测**:先按「取 `fmtlib.fmt` 的头 + `FMT_HEADER_ONLY` 编进
  自己的 TU」实现过,`mcpp test -p soci` 一路走到**链接期**才失败,
  `lld-link: error: duplicate symbol … fmt::v12::detail::dragonbox::cache_accessor<double>::compute_mul`
  (模块对象的 COMDAT 键与 header-only 的不相撞),换成编译库形态后无需任何 define。
  三组 CMake PRIVATE 定义分别落地:`-DSOCI_SQLITE3_SOURCE=1` 进 `cxxflags`(缺它
  `soci-sqlite3.h` 只给两句前置声明,每个 `sqlite3_*` 调用都报 "use of undeclared identifier" ——
  消费者走的恰是**不定义**的那条路,所以它必须止步于本包);带引号的
  `SOCI_LIB_PREFIX`/`SOCI_LIB_SUFFIX`/`SOCI_DEBUG_POSTFIX` 走 `-include` shim(引号穿不过
  描述符 → mcpp → argv 管道,`compat.unixodbc` 撞过同一堵墙);`SOCI_HAVE_SQLITE3` 所在的
  `soci-config.h` 是 CMake `file(GENERATE)` 产物、**不随 tarball 发布**,按「只开 sqlite3」
  时的输出逐字节复刻进 `generated_files`。Boost 不做依赖:不加 `SOCI_USE_BOOST` 时全部源码不碰它。
  其余七个后端**不做 feature**:它们的客户端库要么根本不在索引里(libpq / Oracle / DB2 /
  Firebird),要么驱动管理器按平台来源天差地别而 feature 的 `deps` 没有平台门控(odbc 在 linux 靠
  `compat.unixodbc` 源码构建、windows/macOS 靠系统 SDK);以后加后端是一行 `sources` 加一行
  `deps`,不是重构。实测:`mcpp xpkg parse pkgs/c/compat.soci.lua` → `parse OK`;
  `mcpp test -p soci` 冷验证 → `test result ok. 1 passed; 0 failed`(llvm 23.1.3 / MSVC ABI)——
  `:memory:` 建表、绑定参数双向往返、rowset 迭代、`indicator` 区分 NULL、事务三条路径
  (显式 `rollback()` / 出作用域未 commit 自动回滚 / `commit()`)、后端自带错误码与
  `constraint_violation` 分类、`SOCI_VERSION` 精确断言。消费侧命令行另有两条旁证:实测**无
  `-DNDEBUG`**(所以那批断言是活的,不是空测试)、**无 `-DSOCI_SQLITE3_SOURCE`**(私有定义
  确实没外泄)。⚠️ 后端以 `soci::sqlite3` **工厂对象**取得:`session("sqlite3", …)` 会走 SOCI 的
  动态加载器去 dlopen 一个本包故意不产出的 `libsoci_sqlite3.so`。⚠️ CN 镜像尚未发布到
  `mcpp-res`,按先例用纯字符串 url 回退 GLOBAL,补传后 sha256 不变。新增成员
  `tests/examples/soci`;linux/macOS 两腿交 CI 裁决。

- **`compat.fmt` 12.2.0。** {fmt} 的**头文件形态**(`#include <fmt/format.h>` + 链接)收录,
  即 `fmtlib.fmt`(模块形态)的非模块兄弟:同一个上游归档、同一个 sha256,身份却分开 ——
  想要 `#include` 写法的工程不必为此背上一个自己从不 `import` 的模块 BMI。形态是编译库:
  `sources` 直接抄上游默认 lib 的两份实现 TU(`*/src/format.cc`、`*/src/os.cc`,即 CMake 的
  `add_library(fmt src/format.cc)` 加上 `FMT_OS` 默认 ON 的 `src/os.cc`),
  `include_dirs = {"*/include"}`(前导 `*` 吃掉 `fmt-12.2.0/` 包装层)。没有
  `generated_files`、没有 anchor,也不需要任何 define:`FMT_OS` 在 12.2.0 已不被头文件读取,
  `FMT_SHARED`/`FMT_LIB_EXPORT` 是静态链路上不该定义的 DLL 词法,而 `src/fmt.cc` 是模块 unit,
  归 `fmtlib.fmt`。上游那个**独立的** C API 静态库(`src/fmt-c.cc` + `include/fmt/fmt-c.h`)
  按仓内 sources-only feature 收成 `features = { ["c-api"] = … }`,默认 OFF:只要 C++ 头的
  消费者不付这个 TU。**门控经负向实测**:把 `tests/examples/fmt-c` 的依赖改回纯版本号,它在
  **链接期**报 `lld-link: error: undefined symbol: fmt_vformat` 与 `fmt_vprint`(`fmt_arg`
  的构造在头里是 `static inline`,未解析符号只可能是 fmt-c.cc 的),带 feature 时包构建报
  3 units、不带报 2 units。⚠️ MSVC 的 `/utf-8` 属**消费侧**:上游标记它 PUBLIC 的唯一来源是
  `chrono.h` 的 `"µs"` 字面量,而本包三个 TU 及它们包含的全部头(base.h / format.h /
  format-inl.h)实测均为纯 ASCII;`cxxflags` 只作用于本包 TU,替消费侧表达不了,故不声明,
  只写进描述符注释。⚠️ CN 镜像尚未发布到 `mcpp-res`,按 `compat.rapidcsv` 的先例用纯字符串
  url 回退 GLOBAL;补传镜像后改回 `{ GLOBAL, CN }` 即可,sha256 不变。
  实测:`mcpp xpkg parse pkgs/c/compat.fmt.lua` → `parse OK`;`mcpp test -p fmt` →
  `test result ok. 2 passed; 0 failed`(format.cc 的编译库断言 + os.cc 的
  `getpagesize`/pipe 往返),`mcpp test -p fmt-c` → `1 passed; 0 failed`;`.xpkg.lua` 快照
  里就是本 checkout 这份带 `c-api` 表的描述符,证明解析没落到远端已发布索引。新增成员
  `tests/examples/fmt` 与 `tests/examples/fmt-c`;linux/macOS 两腿交 CI 裁决。

- **`compat.sdl3` 3.4.18。** 在 3.4.2 之外新增版本键(旧键保留,与 `compat.ftxui`
  等既有做法一致)。**补丁号不等于补丁**:这份描述符里真正会失效的东西是源集与两份
  签入 config,所以四处都按两个 tarball 实测过,而不是假定 —— `src/` 只增 4 个文件
  (两个 Vulkan 着色器头落在已整目录 glob 的目录里;另两个是
  `src/video/wayland/SDL_waylandutil.{c,h}`,wayland 本就不在任何列表里),签入的
  windows/macOS config 与 3.4.2 **逐字节相同**(两个平台的源集正是从它们反推的,
  所以这次抬版本它们照用),linux config 的模板只动三行(删掉的 `HAVE__UITOA` 本就
  未定义,新增的 `SDL_EMSCRIPTEN_PERSISTENT_PATH_STRING` 只对 emscripten 有意义),
  上游 `CMakeLists.txt` 的源选择未变(唯一的 `.c/.m` 命中行是缩进)。
  ⚠️ 生成的 linux config **不重新生成**:它是冻结的 CMake 输出,3.4.18 新增而它不知道
  的宏一律读作关闭 —— 与当初裁剪的方向一致,也与「config 只许声明索引真正打了包的
  东西」同源。⚠️ CN 镜像 3.4.18 尚未发布到 `mcpp-res`,按 `compat.ftxui` 7.0.3 的先例
  用纯字符串 url 回退到 GLOBAL(`list_cn_urls.lua` 明写忽略纯字符串 url,所以
  `mirror-cn-reachable` 对这一条是空集);补传镜像后改回 `{ GLOBAL, CN }` 即可,
  sha256 不变(镜像按原样重托管 tag 归档)。
  实测:windows 本地 `mcpp test -p sdl3` 编完并跑通 —— 3.4.18 报出 3 个视频驱动,
  dummy 窗口 320x240、定时器前进,`test result ok. 1 passed`。linux/macOS 两条腿由
  CI 裁决:冻结的 linux config 是这次唯一没有被本地证伪的东西。

- **`compat.libserial` 1.0.0。** LibSerial 的 `SerialPort`/`SerialStream` 以 compat
  形态收录:上游 CMake `LIBSERIAL_SOURCES` 的三个 TU 编成一个 lib,公开头经
  `include_dirs` 暴露。仅声明 `linux`(公开头以 `<termios.h>` 开头、实现触及
  `<linux/serial.h>`,消费者用 `[target.'cfg(linux)'.dependencies]` 门控)。两处上游头
  文件缺陷在包内修复:`SerialPortConstants.h` 用 `uint8_t` 却未含 `<cstdint>`,由
  `generated_files` shim 补上;`SerialPort.h` 的 `call_with_retry` 用了 C++20 已移除的
  `std::result_of`,libc++ 下整个库编不过,由 `install()` 改写为等价的
  `std::invoke_result_t`。GLOBAL 为上游 tag,CN 为 `mcpp-res/libserial` 镜像,
  sha256 相同。

- **`openkal-llvm-runtime` 0.15.4。** 只移动锁定版本:openkal-musl 0.20.1 携带
  openkal-linux 0.16.1(修复线程局部存储镜像的位置)。该包的 `examples/cxx` 探针
  正是发现该缺陷的地方 —— C++ `thread_local` 对象的 guard 字节落在非零邻居上,
  构造函数从未运行;修复后同一探针通过(PR #34)。

- **`openkal-linux` 0.16.1 与 `openkal-musl` 0.20.1。** 0.16.1 修掉一处潜伏缺陷:
  线程局部存储的镜像被放在变量地址之下八字节(段声明 `p_align = 8, p_memsz = 56`
  时,链接器把变量放在 `tp - 56`,而区域按 16 对齐建成 64 深)。0.16.0 新增的
  实现自有 TLS 存储使该缺陷显形:两个带初值的线程局部变量互相读到对方的字节,
  C++ 的 `thread_local` 对象的 guard 字节落到非零邻居上而不构造 —— 由
  openkal-llvm-runtime 的探针在 runner 上报出。0.20.1 只移动锁定版本。
  GLOBAL/CN 与 sha256 的取法与前一行相同。

- **`openkal-linux` 0.16.0、`openkal-macos` 0.13.0、`openkal-windows` 0.11.0、
  `openkal-emscripten` 0.4.0、`openkal-opensbi` 0.8.2、`openkal-musl` 0.20.0。**
  六个同轮仓库的行:GLOBAL 为上游 tag 归档,CN 为字节一致的 gitcode 资源
  (sha256 两次取自上游、一次取自 CN,三者相同)。openkal-linux 以 `mincore` 实测
  映射、以 `mapping_end - RLIMIT_STACK` 与栈下最近映射之上一个 guard gap 的较高者
  为下界;openkal-macos 走 `_pthread_self` 与两个 `_np` 查询(三个名字补进
  `port/libSystem.tbd`);openkal-windows 走 `GetCurrentThreadStackLimits`(声明补进
  `src/win32.h` 与 `port/kernel32.def`);openkal-emscripten 走
  `emscripten_stack_get_base/_end`;openkal-opensbi 只移动锁定版本;openkal-musl 让
  `pthread_getattr_np` 对调用线程给出真实区间、对其它线程一律 `ENOSYS`。同时修掉
  openkal-linux 在 hosted 形态下从未描述自身 TLS 镜像的潜伏缺陷。

- **`openkal` 0.15.0 与六个同轮仓库。** 规范新增 `kal_task_stack`:一个执行上下文可以
  说出自己所在的栈区间(自问自答、不取句柄),用于替换 C 库移植层此前对
  `pthread_getattr_np` 的拒绝。openkal-linux 0.16.0 用 `mincore` 实测映射并以
  `mapping_end - RLIMIT_STACK` 与栈下最近映射之上一个 guard gap 两者中较高者为下界;
  openkal-macos 0.13.0 走 `_pthread_self` 与两个 `_np` 查询(三个名字同时补进
  `port/libSystem.tbd`);openkal-windows 0.11.0 走 `GetCurrentThreadStackLimits`
  (声明补进 `src/win32.h` 与 `port/kernel32.def`);openkal-emscripten 0.4.0 走
  `emscripten_stack_get_base/_end`;openkal-opensbi 0.8.2 只移动锁定版本;
  openkal-musl 0.20.0 让 `pthread_getattr_np` 对**调用线程**给出真实区间、对其它线程
  一律 `ENOSYS`,并撤回对应的 `[c-abi-absent]` 行。同时修掉 openkal-linux 在 hosted
  形态下从未描述自身 TLS 镜像的潜伏缺陷(上下文线程指针落在存储区错误一端),新增
  `tests/conformance_task_tls.cpp` 以非零初值观测该镜像。

- **`compat.libevent` 2.1.13。** Linux、macOS、Windows 分别通过上游 CMake 生成
  平台配置头,再由 mcpp 编译 libevent 核心、HTTP/DNS 扩展和对应系统后端;
  TLS 可选组件未收录。workspace 成员测试事件分派、缓冲区和 HTTP 对象。

- **`compat.muduo` 2.0.3 与 Boost 头组件。** muduo 仅支持 Linux;内联构建
  `muduo_base`/`muduo_net` 源码,按上游 2.0.3 的依赖补充 `compat.boost-any`、
  `compat.boost-circular-buffer`、`compat.boost-concept-check` 并复用既有 `compat.boost-utility`。
  三个新增 Boost 包各有 workspace 成员;muduo 的成员按 Linux 门控。上游归档使用 GLOBAL 地址,
  CN 镜像待补。安装钩子仅修补 C++20 移除的 `shared_ptr::unique()` 与缺失的 `<time.h>`。

- **`compat.yaml-cpp` 0.8.0 与 0.9.0。** YAML 1.2 解析与生成,按上游 CMake 目标原样编译
  (`src/*.cpp` + `src/contrib/*.cpp`),GLOBAL + GitCode CN 镜像字节一致。上游把
  `YAML_CPP_STATIC_DEFINE` 作为静态构建的 PUBLIC 定义;描述符的 `defines` 到不了消费者,
  所以用 `yaml-cpp/dll.h` 的同名遮蔽头送达,测试在编译期断言它到了(MSVC ABI 上缺它就是
  dllimport 链接错误,Linux 上看不出来)。两个版本各有一个测试成员(`yaml-cpp`、
  `yaml-cpp-v080`),都列入 `tests/openkal/members.toml` 在 openkal 上测量。

### Changed

- **候选门只在消费者构建候选包的平台上调度它。** `tests/autoupdate/ci.py` 的
  `member_platforms` 读取消费者清单:无条件依赖在三个平台调度;`cfg(os = ...)` 或
  `cfg(windows)` 下的依赖只在该平台调度;其余条件(环境、架构)不调度任何宿主作业,由包自身仓库
  在目标上测量。mcpp 只锁定宿主解析到的包,向另一平台的 runner 要平台包的锁定证明必然失败;
  `test_ci.py` 覆盖了这条规则。

- **站点的 openkal 分面改为两个取值:`openkal-ecosystem` 与 `openkal-compat`。** 原先的
  「openkal itself / runs on openkal / fails on openkal」是句子而不是名字。构成 openkal 的
  包归入 `openkal-ecosystem`;测试项目在 openkal 依赖图中测得 `runs` 的包归入
  `openkal-compat`。只测得 `builds` 或 `fails` 的包不再归入分面,其页面仍按目标列出测量结果
  与第一条诊断。
- **openkal 测量按改动选成员,不再每次全量。** `compat.py select --base <merge-base>`:
  改动 openkal 家族描述符、`pins.toml`、`compat.py` 才测全部成员;改 `members.toml` 只测
  新增或改动的条目(`[not-portable]` 计入所指成员,`[excluded]` 不选);改
  `tests/examples/<成员>/` 测该成员;改描述符测依赖它的成员。`selftest` 为每条规则各加一例。
- **openkal 的 Windows 目标改名为 `x86_64-windows-musl`。** 依赖图在 Windows 上呈现的是
  musl 的 C 环境,不是 MinGW;`x86_64-windows-gnu` 会被读成 mingw-w64 构建。实测同一依赖图:
  cli11、zlib、cmp-module 仍 runs,curl 仍停在同一条 `curl_setup.h:591`。2026-09-23 之前的
  结果仍记在旧名下。
- **CN 镜像可以由库的维护者自己托管。** `check_mirror_urls.lua` 要求 `CN` 是 gitcode 的
  release 资产(`https://gitcode.com/<owner>/<repo>/releases/download/…`),不再限定
  `mcpp-res` 组织;`mcpp-res` 仍是默认。#463 起 `main` 上的 lint 因 `ZheFeng7110.boost`
  的维护者镜像而失败,现在通过。

### Fixed

- **索引制品按提交只定一次字节,两个托管端提供同一份。** 同一提交重跑发布(夜间 cron)
  会重新打包:条目时间取自检出,于是字节不同;GitHub 以 `--clobber` 替换了资产,GitCode
  不能替换而保留第一份,两端指针却都改成第二份的摘要。2026-09-16 实测 v7649883:
  GitHub `78535f36…`(553573 字节)、GitCode `d89135a3…`(553557 字节),树相同。CN 客户端
  因此拒收 GitCode 的字节并回落到 GitHub(mcpp-community/mcpp#648)。现在
  `tools/publish_mcpp_index.sh` 先复用已发布的同版本字节(先问不可替换的 GitCode),
  新打包则可复现(排序、固定属主/权限/条目时间、`gzip -n`),发布末尾逐端取回比对摘要,
  不一致即失败。xim-pkgindex 在 2026-09-05 以同样方式修过同一缺陷。

### Changed

- **farm 只携带这个 runtime 够得到的东西,并且把「一个钉挪动」这件事在整条链上补齐。**
  三个 farm(`compat.glx-runtime` / `compat.opencl-runtime` / `compat.vulkan-runtime`)
  一起到 2026.09.11,消费者链 `compat.glfw` 3.4.0.1、`compat.opencl` 2026.09.11、
  `compat.vulkan` 1.4.357.2、`compat.sycl-runtime` 2026.09.11 同步。

  ⭐ **剔掉 `libnvidia-pkcs11*`,并撤回它带来的 OpenSSL 依赖。** 它是加密令牌模块,
  由应用自己的 PKCS#11 配置加载,不由任何 GPU 驱动派发;进 farm 只因为名字匹配
  `libnvidia*.so.*`。判据是 `LD_DEBUG=libs`(**带对照**):两条链上 `pkcs11` 出现
  **0 次**,而驱动确实够得到的 `libnvidia-glvkspirv` 出现 6 次、OpenCL adapter 出现
  23 次 —— 对照证明这个仪器分得开,所以 0 是读数不是沉默。它们也是 farm 里唯一需要
  `libcrypto` 的成员,随之消失的还有那条无解的 `libcrypto.so.1.1`(OpenSSL 1.1 上游
  已 EOL)。

  ⚠️⚠️ **一个更早的判据什么都没测到**:把成员删掉看示例还跑不跑 —— 删掉
  `libnvidia-glvkspirv` 示例照样跑。原因是被测二进制和被改的 farm 不是同一个
  (产物目录有两个,钉着不同版本)。**判据又一次指错了对象。**

### Fixed

- **三处只有真跑一遍才会现形的缺陷。**

  ⚠️⚠️ **排除循环遍历了模式表却把模式写死。** `compat.vulkan-runtime` 的
  `never_farm_patterns` 绑定了 `pat` 然后传了字面量 `libnvidia-gtk*`,于是这张表
  **看起来是列表、行为上只有一条**。往里加 `libnvidia-pkcs11` 毫无效果 —— farm 依旧
  81 个成员、两个 PKCS#11 都在,这是「排除」写完之后才发现的。

  ⚠️⚠️ **`readelf -d` 不是传递的,一趟补不完。** 上一版用 `ldd`(答案是整个传递闭包)
  所以一趟够;换成 `readelf` 是对的(它答**文件**说什么,而不是**这台机器**能不能解析),
  但这一轮补进来的库会带来自己的依赖。实测:`compat.glx-runtime` 第一次真安装,
  farm 从 52 涨到 77 **仍缺 9 条**,包括 `libLLVM.so.20.1` 和 `libstdc++.so.6`。
  现在迭代到不动点(带上界防环),再测 **86 个成员、0 缺口、0 封条**。

  ⚠️ 找不到 `readelf` 时那一趟静默返回空,读数与「已完全闭合」相同;现在明确告警,
  且 `compat.glx-runtime` 的工具查找也先查 store 再查 PATH。

  实测(本机,真驱动):`compat.glx-runtime` 86 成员 / 0 缺口,**零直接宿主触达** ——
  4 条走 `xim:nvidia-gl-host-link`、24 条走其它 xim 载荷、其余走 subos 库视图。
  SYCL 示例 `members 49 / walked 49 / findings 无`,Vulkan 示例
  `members 56 / walked 56 / findings 无`,两者都在 RTX 4080 上跑出正确结果。

### Fixed

- **两处只有把 glx 那一版真正跑一遍才会现形的缺陷。** 上一轮我量了 opencl 和
  vulkan,`compat.glx-runtime` 的新逻辑**从头到尾没有被执行过**。

  ⚠️⚠️ **`DT_NEEDED` 里可以是绝对路径。** 这个 farm 的四个 glvnd 厂商入口
  (`libEGL_nvidia`、`libGLESv1_CM_nvidia`、`libGLESv2_nvidia`、`libGLX_nvidia`)
  直接写着 `/lib/x86_64-linux-gnu/...`。loader 对这类条目直接打开、**完全不走
  搜索路径**,所以 farm 既服务不了它也不该为它封 unserved —— 而把它当 soname 会
  去查一个带斜杠的名字,并且造出一个**名字是路径**的 unserved 链接。三个包一并
  跳过这类条目。

  ⚠️ **找不到 `readelf` 时那一趟静默返回空**,读数与「farm 已完全闭合」一模一样。
  这正是这批改动要消灭的那种混淆,只是掉到了工具查找这一层。现在会明确告警,
  并且 `compat.glx-runtime` 的工具查找也和另外两个一样**先查 store 再查 PATH**
  —— 这个包跑在从未被要求装工具链的机器上。

  实测(本机,对着已装的 glx farm 走同一套逻辑):52 个成员、跳过 4 条绝对路径、
  19 条需补,**19 条全部来自生态载荷,0 条 unserved**,没有路径形状的条目。

### Changed

- **`compat.vulkan` 1.4.357.1 —— 移动一个钉,需要一个新版本。**
  上一条把 `compat.vulkan` 对 `compat.vulkan-runtime` 的钉从 2026.09.07 挪到
  2026.09.10,**没有抬 `compat.vulkan` 自己的版本**。对一台已经装着
  `compat.vulkan@1.4.357.0` 的机器,那份已安装副本里**记着的**仍是 2026.09.07;
  而同时**自己也直接声明** `compat.vulkan-runtime` 的消费者(mcpp 的图形示例在
  `cfg(linux)` 下就是这么写的)拿自己的钉去比,于是构建停在
  `irreconcilable versions`。

  ⚠️⚠️ **本地测不出来**:重新解析过索引的机器两边都读到 2026.09.10,毫无冲突。
  它是在 CI 上、一个 `~/.mcpp` 是热的 runner 上现形的。**「本机绿」在这一类升级
  问题上等于零信息量。**

  ⭐ 规则:**一个包如果钉着另一个包的版本,那个钉挪动时它自己必须换版本** ——
  换版本买到的是一次重装,重装才会按当前索引重新记录。`1.4.357.0` 保持原样,
  已经持有它的机器照原样解析。

### Changed

- **三个 host farm 改为对自己的成员负责,并且对宿主只保留一条具名的触达**
  (`compat.glx-runtime` 2026.09.10、`compat.opencl-runtime` 2026.09.10、
  `compat.vulkan-runtime` 2026.09.10)。

  这三个包的成员由**文件名模式**决定,而完整性(如果检查的话)对着的是**另一个
  集合** —— ICD 清单里的库。模式存在的理由恰恰是「专有驱动会按名字 dlopen 自己
  家族的成员,没有任何 `DT_NEEDED` 遍历看得见」;既然这么说了,那些成员在别处也
  得当作可达的 —— 而它们不是。**从来没被验证的,正是模式为之存在的那一半。**

  实测(装了 NVIDIA 驱动的宿主,用 mcpp 自己的 dlopen 面检查):
  `compat.glx-runtime` 52 个成员缺 30 条闭包边(它根本没有闭包遍历)、
  `compat.vulkan-runtime` 76 个缺 5 条、`compat.opencl-runtime` 缺 4 条 ——
  最后这 4 条就是 mcpp-index#376 报的那几条(该 issue 标题写的是 vulkan,
  实际观测到的来自 opencl)。

  ⚠️ **配方里「种子不能取整个 farm」的理由测的是排除之前的集合。** 它写着闭包会
  拉进 64 个库、GTK 在其中 —— 那是对「模式匹配到的每个文件」成立,因为
  `libnvidia*.so.*` 也匹配驱动的设置界面。farm 是模式匹配**减去**
  `never_farm_patterns`,对**那个**求闭包在本机只新增 5 个,GTK/GLib/Pango/Cairo
  一个都没有。**结论会被复查,理由不会。**

  ⭐ 新规则:一个成员需要的每条 soname 都有**明写的答案**,没有静默分支。
  1. 生态发布了它 —— 在 `xpm.linux.deps` 里声明,从已装载荷取
     (新增 `xim:openssl`、`xim:mesa`);
  2. 不可再分发的专有驱动用户态 —— 也走包:新增
     `xim:nvidia-video-host-link` 拥有「宿主的 `libnvcuvid.so.1` 在哪」这一个
     问题,和 `libcuda-host-link`/`nvidia-gl-host-link` 同形;
  3. 两者都不是、也不可能成为 —— 写进配方的 `UNSERVED` 表**并附理由**
     (今天只有 `libcrypto.so.1.1`:OpenSSL 1.1 上游已 EOL,而只有 NVIDIA 的
     PKCS#11 提供者要它,没有任何 OpenCL/Vulkan 入口够得到);
  4. 以上都不是 —— 安装时**打警告点名**。这一条是关键:farm 从生态之外拿了什么,
     必须是有人写下来的清单,而不是残留物。

  **没有任何一条分支会为成员去 /usr/lib 收一个新文件。** `compat.glx-runtime`
  一条都不收:那 30 条全部来自已装载荷(4 条 `libnvidia-*` 来自
  `xim:nvidia-gl-host-link`,其余 26 条来自 `xim:graphics` 拉起来的栈)。

  ⭐ 判据落在 mcpp 会问的那个问题上:成员的 `DT_NEEDED` 用 `readelf -d` 读,
  归属只对着 farm 这一个目录判。**先前用 `ldd` 是错的** —— 它答的是「在这台机器
  上能不能解析」,而这台机器包含宿主默认目录,于是宿主碰巧有的 soname 读成已解析、
  从不被记录,而消费者的搜索路径里没有宿主。实测:`libcrypto` 那两条对这一趟不可见,
  却被 mcpp 在上一层从同一个目录报了出来。

  实测结果(本机,opencl farm):`members 48 / walked 47 / missing 0`,
  只剩 `libcrypto.so.1.1` 一条 dangling —— 正是明写为 unserved 的那条。
  改动前是 4 条 missing。

  ⚠️ 抬版本键是必须的:`install()` 的产物烤进已安装载荷,不换键的机器会一直留着
  未闭合的 farm。消费者 `compat.glfw` / `compat.opencl` / `compat.vulkan` 同步重钉。

### Added

- 收录 `compat.sdl3` 3.4.2 —— SDL3 窗口/输入/音频层,从源码构建(形态 E)。
  它是 `compat.sdl2` 的**兄弟而非替代**:两者是不同 API、不同 soname。
  比 SDL2 好办的两点都是实测:**tarball 没有符号链接**
  (`tar tvzf|grep -c '^l'` → 0),所以不需要 SDL2 那种 `-nosymlinks` 重打包托管;
  以及**配置分发器是上游自带的** —— windows/macOS 的 config 都是签入的,
  只有 linux 会掉进 `SDL_build_config_minimal.h`(那份根本没有视频驱动)。
  所以只生成**一份** config,而且只有 linux 用它。
  ⚠️ 生成它必须用**索引自己的工具链 + 索引自己的 X11 头** —— mcpp 的 gcc 自带
  sysroot,看不见 `/usr/include`,不喂索引的头 SDL 的检测会直接失败退出。
  ⚠️⚠️ **config 只许声明索引真正打了包的东西**,这是规则不是偏好:CMake 探的是
  它运行的那台机器,宿主有什么就开什么,然后在这里编不过。三个是靠失败的构建
  一个个抓出来的 —— XSCRNSAVER(`X11/extensions/scrnsaver.h` 找不到)、LIBTHAI、
  HIDAPI_LIBUSB;XTEST/XSYNC 一并预防性关掉。剩下的是**可核对**的:配置里所有
  会被 `dlopen` 的库共 7 个,每一个都有对应的包(fribidi + X11 六件套),
  与 `linux.deps` 一一对应。
  源集不是"读 CMakeLists 猜的":configure 之后从
  `CMakeFiles/SDL3-static.dir/build.make` 把 CMake 真正选中的 266 个源读回来,
  归并成 **73 个整目录 + 1 个部分目录**(`src/core/linux`,跳过 dbus/IME 那 6 个
  文件 —— 与 `compat.sdl2` 跳过的是同一批,它们不自 guard)。
  macOS/Windows 不用生成的 config,所以它们的源集是**从签入 config 里开了哪些
  driver 反推的**;windows 有一处不显然:`SDL_THREAD_GENERIC_COND_SUFFIX` /
  `_RWLOCK_SUFFIX` 意味着条件变量和读写锁回退到 generic 实现,所以要单独带上
  `thread/generic/SDL_syscond.c` 与 `SDL_sysrwlock.c` —— **只这两个**,其余四个
  与 windows 版同名。
  测试用 SDL 的 **dummy 视频驱动**,三个平台上无显示器都能跑:断言头与运行时
  版本一致、编译进来的驱动表里有 dummy 与 offscreen(掉进 minimal config 就一个
  都没有)、dummy 驱动真能初始化并建出 320x240 的窗口和同尺寸 surface、
  以及计时器会前进。
  实测:linux · gcc 16.1.0 与 linux · llvm 22.1.8 两条腿都编过(267 个 TU)并跑通;
  macOS/Windows 由 CI 裁决。CN 镜像 `gitcode.com/mcpp-res/sdl3` 已建并验过逐字节相同。

- 收录 **vulkan-rt 依赖的八个通用库**,一次补齐:`compat.glm` 1.0.2、
  `compat.doctest` 2.4.12、`compat.argparse` 3.2、`compat.mio` 2023.3.3、
  `compat.gzip-hpp` 0.1.0、`compat.cpptrace` 1.0.4、`compat.libassert` 2.2.1、
  `compat.libcoro` 0.16.0。八个都带**已验证的 CN 镜像**
  (`gitcode.com/mcpp-res/<slug>`,逐个比对 sha256 与 GLOBAL **逐字节相同**,
  8/8),八个都带 workspace 成员做行为断言。
  四个不是「拉个头文件就完事」,记在配方里:
  ⚠️ **`compat.gzip-hpp`** 冻结在一个已经编不过的点上:`utils.hpp` 六处、
  `decompress.hpp` 一处用 `uint8_t` 却不 include `<cstdint>`(实测 gcc 16.1.0)。
  而且它是**消费者侧**失败 —— 本包一个 C++ TU 都没有,`cxxflags = {"-include",
  "cstdint"}`(`compat.redis-plus-plus` 的修法)到不了出错的 TU。唯一可用的杠杆是
  同名遮蔽头 + `#include_next`,与 `compat.catch2` 修 `<new>` 是同一招;
  `include_dirs` 因此必须 `mcpp_generated` 在前,调换两行会静默失效。
  ⭐ **`compat.cpptrace`** 是形态 E 去掉 config 头:六个符号后端、六个 unwinder、
  三个 demangler **每个文件自己 `#ifdef`**,所以源列表是一条 glob,配置全在 defines。
  选的后端一律**零外部依赖**:unix 走 libgcc 的 `_Unwind_Backtrace` + `dladdr` +
  `__cxa_demangle`,windows 走 DbgHelp。⚠️ 代价写在配方里:`dladdr` 不读 DWARF,
  所以栈帧有函数名、**没有 file:line**;要行号得再加一个 libdwarf 包,留作 feature。
  **`compat.libassert`** 依赖上面那个(上游是 FetchContent 一份进自己的树,这里是
  正经依赖,消费者链两次也只有一份 cpptrace);magic_enum **不需要** —— 读 CMakeLists
  会发现它只在 `LIBASSERT_BUILD_TESTING` 下打开,库源码一次都没提过它。
  ⚠️ **`compat.libcoro`** 只出**核心**:上游 networking 默认开,但它的 c-ares 在
  `vendor/c-ares` 这个 **git submodule** 里,而 GitHub 归档从不含 submodule
  (实测 `find vendor -type f` → 0 个文件)—— 这个产物根本编不出网络那半。所以源列表
  是上游 `LIBCORO_SOURCE_FILES` 在 `if(LIBCORO_FEATURE_NETWORKING)` 之前的部分,
  逐条转录而非 glob(`scheduler.cpp`/`poll.cpp`/epoll/kqueue/`net/` 全都不自 guard)。
  另外 `coro/export.hpp` 是 `generate_export_header` 生成的,tarball 里没有,
  缺了它第一个 TU 就 fatal error;快照进 `generated_files`,`CORO_STATIC_DEFINE` 走
  `defines`(要到消费者)而非 `cxxflags`。
  测试都断言真行为而非「能编译」:glm 断言叉积/列主序/`GLM_FORCE_DEPTH_ZERO_TO_ONE`
  下近平面映射到 0;gzip 断言 gzip magic + 真的变小 + 往返;cpptrace 断言四层调用链
  的帧数与**互不相同**的返回地址;libassert 走**失败路径**,断言报告里有表达式原文、
  消息和两个操作数的值,并且拿到了非空 stacktrace(这条同时证明 cpptrace 是传递到达的);
  libcoro 用 200 个协程在 `coro::mutex` 下累加。

- 收录 `khronos.vulkan-hpp` 1.4.357.0 —— Vulkan 的 C++ 绑定,按 Khronos 现在自己
  发布的形态消费:`import vulkan;` / `import vulkan_video;`。⭐ 这是本索引第一个走
  **形态 C 第一条分支**的包(上游自带 `.cppm`,直接点名),此前所有模块包都是合成
  包装体。描述符里没有一行包装代码:导出面是 Khronos 从 XML registry 生成的。
  载荷取 **Vulkan-Headers** 的 tarball,与 `compat.vulkan-headers` 同一个 URL、
  同一个 sha256 —— Khronos 把生成好的 `vulkan.cppm` / `vulkan_video.cppm` 随每个
  Vulkan-Headers tag 一起发。指向 Vulkan-Hpp 仓反而更差,三条都实测过:该仓没有
  `vulkan-sdk-*` tag(404),Vulkan-Headers 在那里是 git submodule 而 GitHub 归档
  永远不含 submodule,以及由此产生的第二份 `vulkan/` include 根会让 `vulkan.hpp`
  由 `-I` 顺序决定。同一份 tarball 则让两个包不可能错配 —— 模块单元开头就是
  `VULKAN_HPP_STATIC_ASSERT( VK_HEADER_VERSION == 357 )`。
  命名空间取 `khronos` 而非 `compat`(本索引里 namespace 是消费形态的契约:
  `compat.*` 按头文件消费,归属 namespace 承诺 `import`);**模块名保持上游的
  `vulkan` / `vulkan_video`**,不加索引前缀,否则所有 Vulkan-Hpp 文档对 mcpp 用户
  都是错的。`import_std = true` 不是偏好:单元第 27 行是无条件的
  `export import std;`,上游 CMake 也正因此把模块目标 gate 在
  `23 IN_LIST CMAKE_CXX_COMPILER_IMPORT_STD` 上。依赖取 **loader**
  (`compat.vulkan`)而不只是头:Vulkan-Hpp 默认 **静态 dispatcher**
  (`VULKAN_HPP_DISPATCH_LOADER_DYNAMIC` 在没有 `VK_NO_PROTOTYPES` 时为 0),
  `vk::enumerateInstanceVersion()` 会编成对 `vkEnumerateInstanceVersion` 的直接
  调用,只依赖头会得到一个"能编译、每个消费者都链接失败"的包。
  与上游 `Vulkan::HppModule` 一致地**不定义任何 `VK_USE_PLATFORM_*`**:那些宏按
  平台互斥、无法做成可移植的 feature,而可移植路线也不需要它们 —— GLFW/SDL2 交回
  的 `VkSurfaceKHR` 包成 `vk::SurfaceKHR{ raw }` 即可,surface/swapchain 本身在
  模块里是无条件存在的。
  新增 workspace 成员 `tests/examples/vulkan-hpp-module`(两个测试:`module.cpp`
  全文无 `#include`,断言枚举量取值、`sType` 默认、`format_traits` 的 constexpr
  结果、`raii` 层的编译期成员,以及经静态 dispatcher 打到 loader 的两次真实调用;
  `video.cpp` 单独证明第二个模块单元被编译 —— 它 `import vulkan;`,只能排在第一个
  之后,而 `sources` 只是一张无序的表)。
  实测:linux · gcc 16.1.0 与 linux · llvm 22.1.8 两条腿都产出两个 BMI/PCM 并跑通;
  macOS 与 Windows 走的是与 llvm 腿相同的 clang 路径,其运行期一半早已由
  `tests/examples/vulkan` 在三条腿上证明(调用的是同一批 loader 入口)。
  ⚠️ `x86_64-windows-gnu`(mingw)不可用,也不是 CI 腿(索引的 windows 工具链是
  llvm/MSVC ABI):GCC-on-PE 把模块归属的函数内静态量
  `vk::errorCategory@vulkan()::instance` 放进消费者对象的普通 `.bss`,与模块对象里
  的 COMDAT 副本撞成 `multiple definition`;且 `compat.vulkan` 的 windows 入口是
  MSVC 形态的 `vulkan-1.lib`,mingw 的 ld 找不到。两条都不是描述符能修的。

- 收录 `mcpplibs.rules-cuda` 0.1.0 —— 把「怎么编一个 CUDA 设备翻译单元」收成一条
  可 import 的构建规则(`host-module = true`)。⭐ **一个仓库都不用新建**,与
  `grpcgen` 同形:描述符指向 mcpp 自己**源码 tarball** 的一个子路径
  (`*/examples/09-cuda-kernel/rules-cuda/mcpp.toml`)。规则与它所讲的协议
  (构建程序协议 v7)由同一次发布产出,指向同一份 tarball 因而不是权宜之计,
  而是让两者不可能错配。需要 mcpp >= 2026.9.5.2。
  实测:示例工程去掉 path 依赖、改写一行 `[dependencies.mcpplibs]` 后,
  在 RTX 4080 上构建并跑出 `12 24 36 48`。

- 收录 CUDA 设备侧的六个适配包:`compat.cudart`(CUDA Runtime)与
  `compat.cublas` / `cufft` / `curand` / `cusolver` / `cusparse`(五个算子库)。
  载荷一律来自 xim(`xpm.linux.deps` 接线),本仓库只回答「怎么对它构建」:
  install() 把载荷的 `include/` 与 `lib/*.so*` 链进包自己的目录,
  `include_dirs` / `-L` / `runtime.library_dirs` 因而全部落在包内。
  一律走 12.x 线 —— 设备运行时不得新于它将遇到的驱动,而 `xpm.<platform>.deps`
  按 OS 读取而非按版本,所以一份描述符只指一条线。
  ⚠️ 两处上游造成的耦合写在配方里:`compat.cudart` 额外依赖 `xim:cuda-nvcc`,
  因为 12.x 线的 `crt/host_config.h` 在编译器组件里而 `cuda_runtime.h` 无条件
  include 它;以及 NVIDIA 的 `.so` 带 `RUNPATH = $ORIGIN`,它会**关掉**可执行
  文件继承来的 DT_RPATH,所以 glibc 2.34 合并进 libc 的三个存根
  (`librt.so.1` / `libpthread.so.0` / `libdl.so.2`)必须一并链进同一个目录 ——
  否则程序在 `main` 之前就以 `librt.so.1: cannot open shared object file` 退出。
- 新增工作区成员 `tests/examples/cuda-curand`:无设备的机器上断言库能加载并
  应答(即上面那条 `$ORIGIN` 缺陷的判据),有设备时再断言生成值落在 [0,1]
  且均值接近 0.5。五个算子库包由同一模板生成,`-l` 名逐个读自上游归档;
  cuRAND 载荷最小(85 MB,对比 cuBLAS 的 933 MB),因此它是每个 PR 都跑的那个。

### Changed

- `compat.sycl-runtime` 2026.09.10 与 `compat.cuda-driver` 2026.09.10:驱动一侧
  的 farm 由**枚举哨兵目录**得到,不再手写 `libcuda.so.1` 一个名字,并把哨兵
  依赖钉到 `xim:libcuda-host-link@0.0.2`。手写的那一半正是错的那一半:
  `libur_adapter_cuda.so.0` 的 DT_NEEDED 里除 `libcuda.so.1` 之外还有
  `libnvidia-ml.so.1`,farm 没有携带,适配器加载失败,CUDA 后端整个消失,
  程序以退出码 134 终止且不打印任何异常文本(mcpp#596)。哪些驱动库存在是
  哨兵包的问题;读它的目录得到的 farm 无法与它不一致,而写死文件名的 farm 已经
  不一致了。旧版本键保留:本文件只有一个 `install()` 且不读 `pkginfo.version()`,
  所以旧钉今天安装得到的仍是当前 farm,新版本键的作用是让已经装过该目录的机器
  重新安装。
- `compat.sycl-runtime` 明确声明**不服务** `libOpenCL.so.1`。载荷自带 OpenCL
  适配器,而 `compat:opencl` 会连带引入宿主专有 OpenCL 驱动的 farm,把一份
  随机器而变的厂商面塞进每一个 SYCL 工程;实测中它还提供了 `libnvidia-ml.so.1`,
  从而遮住上一条正在修的缺口。需要该后端的工程在自己的 manifest 里声明
  `compat:opencl`。

- `compat.cuda-runtime` 改名为 `compat.cuda-driver`,并改正 `repo` 字段。
  NVIDIA 词汇里 "CUDA Runtime" 专指 `libcudart`,而本包 farm 的是驱动的
  `libcuda.so.1`;它的 `capabilities` / `provides` 从第一版起就写作 `cuda.driver`,
  只有包名不一致。旧条目冻结保留,`compat.cuda-runtime@2026.09.05` 继续解析到
  同一份实现;工作区成员 `tests/examples/cuda-driver`(原 `cuda-runtime`)同时
  依赖新旧两个名字,让这条过渡承诺有判据。

- 收录 `compat.boost-beast` 1.92.0（Boost.Beast，HTTP/WebSocket），沿 modular-boost
  拆包路线一次性补齐其 24 个传递依赖：`boost-asio`、`boost-align`、`boost-bind`、
  `boost-compat`、`boost-container`、`boost-container-hash`、`boost-core`、
  `boost-describe`、`boost-endian`、`boost-intrusive`、`boost-io`、`boost-logic`、
  `boost-move`、`boost-mp11`、`boost-optional`、`boost-predef`、
  `boost-preprocessor`、`boost-smart-ptr`、`boost-static-string`、`boost-system`、
  `boost-type-index`、`boost-utility`、`boost-variant2`、`boost-winapi`。
  29 包 include 树两两不相交、闭包逐 include 核实；`boost-asio` 经 default
  feature 携带 `BOOST_ASIO_DISABLE_BOOST_CONTEXT_FIBER` / `..._DATE_TIME`
  与 `BOOST_ASIO_HAS_THREADS`（llvm-on-Windows 无 `_MT`/`BOOST_HAS_THREADS`，
  不钉定会静默退化为 null_thread 且 VERSION_TAG 跨 TU 漂移），保持家族
  header-only。新增 `boost-beast`、`boost-asio`、`boost-family` 三个工作区
  成员；其中 `boost-family` 为大测试成员，一个工程 6 个测试文件覆盖全部
  23 个没有专属成员的小依赖包（core/smart-ptr、container/intrusive/
  optional/static-string、mp11/describe/preprocessor/type-index/predef、
  system/compat/bind、endian/container-hash/logic/align、io/utility/
  winapi）。
- 收录 `gzj-creator.galay` 5.0.2 原生 Form-A 模块包，覆盖 `galay.utils` 与
  `galay.kernel` 默认模块，并加入 Unix 示例工程和索引文档。

### Fixed

- `tests/examples/sycl-runtime` 的判据由**三个手写 soname 的 dlopen**改为
  **对 farm 全体成员做 DT_NEEDED 闭包走查**。farm 有 26 个成员而断言只有三个
  名字,坏掉的两个不在其中,所以这条判据在缺陷存在期间一直是绿的。改用 dlopen
  全体成员仍然不够:dlopen 量的是**进程**,而进程的搜索路径上不止本包放的东西
  —— 实测中另一个 farm 提供了 `libnvidia-ml.so.1`,把本包的缺口遮成通过。
  现在的走查只看 farm 自己,并区分三种读数:解析到、farm 里存在但悬空(无驱动的
  机器,记 note)、farm 根本没有(打包缺口,失败)。三条腿都实测过:补全后 26/26
  通过;拿掉 NVML 后点名成员与 soname 失败;把驱动链改为悬空后 24/26 通过。

- 跟进 Galay 5.0.1 对 C++23 module prelude 的跨平台 intrinsic 头文件守卫修复，
  避免 Clang 在 Linux/macOS 上错误转发 `intrin.h`。
- 跟进 Galay 5.0.2 将 `AioCommitAwaitable::await_suspend` 的类外模板定义放回
  `galay::async` 命名空间，修复 Clang 22 导出 `galay.kernel` 时的模块语义错误，
  同时保留 Linux `USE_EPOLL` AIO 后端行为。

### Docs

- 记录 Galay 5.0.2 归档的双下载 SHA256 校验，以及 PR #285 的全平台 CI 验证结果。
