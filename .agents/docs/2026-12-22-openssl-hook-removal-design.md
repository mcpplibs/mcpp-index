# 补充设计：OpenSSL 与 MySQL 全部走源码包，删掉三个安装钩子

> 日期：2026-12-22　状态：**实施中**（D1–D4 已确认；D5、D6 按建议执行。实施记录见 §8）
> 前置：`.agents/docs/2026-12-22-openssl-mcpp-native-design.md`（下称"原设计"，§15 是实施记录）。本文取代它的 D2（接受 no-asm）、D3-d（旧版本保持钩子）和 §11–§12 的 WS-M（MySQL 独立轨道）。

## 0. 结论

1. **可以做到。** `compat.openssl`、`wellwei.libmysqlclient`、`compat.mysql-connector-cpp` 三个安装钩子全部删掉，改为"独立仓库的源码包 + `mcpp.toml`"。
2. **OpenSSL：汇编接得进 `mcpp.toml`，性能持平。** 原型 AES-256-GCM 8750 MB/s，钩子编的 3.5.9 是 8743 MB/s。
3. **MySQL：原型在 Linux 上整条链路通过**（X DevAPI + JDBC + 客户端，gcc 与 llvm），不需要过渡方案。
4. **使用者的 `mcpp.toml` 和代码不用改。**
5. **MySQL 进图有三处必须处理的问题**，都有实测过的解法（§3.3）：语言标准、protobuf 重名、JDBC 与 X DevAPI 的头文件重名。其中语言标准那一处**编得过、运行时崩溃**。
6. **要破例换归档**：OpenSSL 四个版本（D1 已确认），以及 MySQL 8.4.6、26.7.0（D5，待确认）。
7. **macOS 和 Windows 都还没试**，是最大的剩余风险。

## 1. 现状

| 包 / 版本 | 构建方式 | 问题 |
|---|---|---|
| `compat.openssl` 3.5.9、3.5.1 | `install()` 跑 Configure + make | 要 perl / make / VS；只能用本机 `cc` 编给本机 |
| `compat.openssl` 3.5.10、4.1.1 | 源码包，无钩子 | **性能差**：无汇编，优化级别跟随使用者的 profile |
| `wellwei.libmysqlclient` 8.4.6 | `install()` 跑 CMake | 写死 `/usr/bin/cc`；按 C++ ABI 分支；模块名在安装时改写 |
| `compat.mysql-connector-cpp` 26.7.0 | `install()` 跑 CMake | 同上；Lua 里有 5 处源码补丁；随包的 protobuf 等合并进一个 `.a` |

索引里约 10 个包固定在 OpenSSL 3.5.9，`yizhinailong.mcr` 固定 3.5.1，多数使用者走的仍是钩子。两个 MySQL 钩子读 OpenSSL 钩子装出来的 `lib/libssl.a`，所以三者必须在**同一个索引 PR** 里切换。

## 2. "用户侧不受影响"的判定标准

每一条都通过，索引才能切换。

| # | 标准 | 现状 |
|---|---|---|
| C1 | 使用者的 `mcpp.toml`、`import` / `#include`、模块名、feature 写法不变 | Linux 原型满足 |
| C2 | AES-256-GCM、SHA-256、RSA / ECDSA 签名速度不低于钩子版本的 90%（默认构建与 `--release`） | Linux x86_64 的 AES、SHA 已达到；其余未测 |
| C3 | 平台不缩水：Linux x86_64 / aarch64、macOS arm64 / x86_64、Windows x64 | OpenSSL 见 §3.1；MySQL 只验证了 Linux x86_64 |
| C4 | OpenSSL 导出符号集合与钩子版本一致（含 legacy provider） | 未比对 |
| C5 | 已装过旧包的机器，切换后构建正常 | **未验证，可能推翻方案**，最先做 |
| C6 | 链接行为一致：静态链接，系统库相同 | OpenSSL 满足；MySQL 在 Linux 上只需 `-lresolv` |
| C7 | MySQL 能连**真实服务器**收发数据（明文与 TLS、经典协议与 X 协议） | 未做。现有索引测试只查 ABI，原型只连到"连接被拒" |
| C8 | 使用者把 `standard` 设为 `c++23`、`c++26` 时，编得过**且运行行为与现在一致** | 原型编过；行为靠 §3.3 的办法保证 |

接受并写进描述符注释的差异：

- `OPENSSLDIR`：钩子版本指向安装目录里的 `ssl/`（没有证书），源码包是 `/usr/local/ssl`。MySQL 的默认路径两者相同（钩子没有设 `CMAKE_INSTALL_PREFIX`，本来就是上游默认值）。
- 能力声明：OpenSSL 钩子版本声明 `provides = ["platform-sdk"]`，源码包不绑定本机 libc，不再声明。

## 3. 实测（2026-12-22，本机）

### 3.1 OpenSSL

16 KB 数据块，MB/s：

| 构建 | AES-256-GCM | SHA-256 |
|---|---|---|
| 3.5.9 钩子版，默认 / `--release` | 8743 / 8723 | 2617 / 2621 |
| 3.5.10 源码包现状，默认 / `--release` | 131 / 205 | 239 / 560 |
| 3.5.10 源码包 + `-O3`，默认 | 212 | 563 |
| **3.5.10 汇编原型（llvm），默认 / `--release`** | **8750 / 8758** | **2625 / 2621** |
| 3.5.10 汇编原型（gcc 16.1），`--release` | 8771 | 2621 |

- Linux x86_64：38 个 `.s`、19 个汇编宏，llvm 与 gcc 都编过；已知答案与 TLS 1.3 回环通过。
- Linux aarch64 musl：22 个 `.S`，gcc 交叉编过；qemu（`max`、`cortex-a53`）下通过。模拟器里的速度无意义，未测。
- 生成工具必须处理：`prepare.pl` 只认 `.c`，要放开 `.s` / `.S`；汇编配置下 C 标准用 `gnu11`（`c11` 关掉 `asm` 关键字）；`configuration.h`（`RC4_INT`、`OPENSSL_NO_ASM`）和 `buildinf.h` 按架构分支；保留 musl 的 `strerror_r` 补丁。

### 3.2 MySQL 原型（Linux x86_64）

源文件清单取自上游自己的 CMake 配置；zlib、zstd、lz4、OpenSSL 换成索引里的包。

| 部分 | 编译单元 | 生成文件 |
|---|---|---|
| `libmysqlclient` | 153（另 45 个自带 zlib / zstd，不再编） | `my_config.h` |
| Connector 自身（X DevAPI） | 46 | `config.h`、版本头、12 个 `.pb.cc/.pb.h` |
| Connector 自带 protobuf-lite 3.19.6 | 32 | — |
| Connector JDBC（`jdbc` feature） | 25 | 4 个配置 / 版本头 |

结果：

- 工具链：gcc 16.2.0 与 llvm 23.1.3。
- `libmysqlclient`：gcc 下不改源码第一次即编过；`#include` 与 `import` 两种用法运行通过。
- Connector：按 §3.3 处理后，现有 JDBC 示例（同时 `import` 两个模块）在两个编译器、`c++23` 与 `c++26` 下通过；与 `compat.protobuf` 同图通过；X DevAPI 建连接走到"连接被拒"。
- 版本差异：zlib 1.3.1 → 1.3.2，zstd 1.5.7 → 1.5.7，lz4 1.9.4 → 1.10.0。

### 3.3 进图带来的三个问题

**(1) 语言标准。** mcpp 的 C++ 标准全图统一，跟随根包（默认 `c++23`）。上游按 `c++17`（Connector）和 `gnu++20`（客户端）编。直接按 `c++23` 编：

- Connector 有一处编不过（`data_source.h` 的 `std::set` 靠 `variant` 的非 `explicit operator bool` 做比较）。
- **更严重**：`cdk/foundation/error.h:134` 的 `operator==` 在 c++20 起会递归调用自己。实测同一段代码 `c++17` 返回正确结果，`c++23` 栈溢出崩溃。编译器只给警告，mcpp 默认构建里看不到。

解法（已实测）：在源码包里用按文件的 flags 固定上游标准。

```toml
[build]
flags = [ { glob = "**/*.cpp", cxxflags = ["-std=c++17"] } ]     # Connector
# libmysqlclient: { glob = "**/*.cc", cxxflags = ["-std=gnu++20"] }
```

实测生效（库按 `201703` 编，应用仍是 `202302`），Connector 因此不需要任何语言层补丁。客户端在 llvm + `gnu++20` 下要给 `my_malloc.cc` 补一行 `#include <cstdlib>`。mcpp 文档写了不要在 `cxxflags` 里放 `-std`，所以这是**没有承诺的行为**，见 D6。

**(2) protobuf 重名。** 使用者同时依赖 Connector 和 `compat.protobuf`（35.1）时，链接出现 359 处重复定义。解法（已实测）：Connector 包内编译单元加 `-Dprotobuf=mysqlx_protobuf`，改掉自带副本的命名空间；之后两者同图通过。不改用索引的 35.1：版本跨度大，要改 CDK 代码并重新生成协议代码。

**(3) 头文件重名。** JDBC 和 X DevAPI 各有一个 `version_info.h`，`include_dirs` 要把 X DevAPI 的生成目录排在前面。

## 4. 方案

### 4.1 OpenSSL 源码包（`mcpplibs/openssl`）

生成配置从 3 份变 5 份：

| 生成配置 | 汇编 | 谁生成 |
|---|---|---|
| `linux-x86_64` | 有 | linux runner |
| `linux-aarch64` | 有 | linux runner（perl 交叉生成） |
| `darwin64-x86_64-cc` | 有 | macOS runner |
| `darwin64-arm64-cc` | 有 | macOS runner |
| `VC-WIN64A` + `no-asm` | 无（与钩子版本相同） | windows runner |

```toml
[build]
c_standard = "gnu11"            # Windows 下是否可用待验证
sources    = [ "...公共 .c..." ]

[features]
default   = ["optimized"]
optimized = { flags = [ { glob = "**/*.c", cflags = ["-O3"] } ] }

[target.'cfg(all(linux, arch = "x86_64"))'.build]
cflags  = ["-DAES_ASM", "-DOPENSSL_CPUID_OBJ", "..."]
sources = ["crypto/aes/aesni-x86_64.s", "crypto/x86_64cpuid.s", "..."]
```

- 汇编按架构默认开启，不做成 feature（关闭它等于删源文件，feature 只能叠加）。
- `optimized`（默认开）：`default-features = false` 时跟随使用者的 profile。依赖图里只要有一个包要默认 feature，它就仍然开着。
- `enable-xxx` 类选项有人需要时再做成 feature；`no-xxx` 类裁剪不做。

### 4.2 MySQL 源码包

两个新仓库：`mcpplibs/libmysqlclient`、`mcpplibs/mysql-connector-cpp`，做法与 `mcpplibs/openssl` 相同：上游归档 + 生成工具 → 发布归档（自带 `mcpp.toml`），CI 在各平台构建和测试。

| 内容 | 处理 |
|---|---|
| 源文件清单、配置头 | 生成工具在各平台 runner 上跑上游 CMake 配置取得；关掉本机可选项探测（如 NUMA），避免生成机器的环境进入产物 |
| zlib、zstd、lz4、OpenSSL | 用索引里的包，删掉自带副本 |
| protobuf | 保留自带 3.19.6 lite 并改命名空间；`.pb.cc` 预先生成后随归档发布 |
| rapidjson | 保留自带（只有头文件，私有） |
| 源码补丁 | 从 Lua 移到源码仓库里的补丁文件，打不上就失败 |
| 模块 | `libmysqlclient.cppm`、`connector.cppm` 作为归档内的文件，不再安装时改写或生成 |
| 名字与 feature | `wellwei.libmysqlclient`、`compat.mysql-connector-cpp`、`jdbc`、`staticlib` 全部不变 |
| 优化级别 | 同 OpenSSL：默认 feature `optimized`（钩子版本是 `Release`） |
| 对 OpenSSL 的依赖 | 仍固定 `3.5.9`，与现在一致；放宽版本范围不在本批 |
| `requires = c++-abi=…` | 保留，除非 T4 实测过 Linux + libc++ |

**标准固定的防护**：每个仓库放一个和库源文件匹配同一条 glob 的编译单元，内容是 `__cplusplus` 不等于预期值就 `#error`。将来 mcpp 改了这个行为，构建会直接失败，不会变成运行时崩溃。

**平台差异**（移自钩子，尚未验证）：Windows 的 `DEFAULT_TMPDIR` 改空串；Windows 系统库 `dnsapi`、`secur32`、`bcrypt`、`shlwapi`、`ws2_32`；macOS 部署目标 14.0；MSVC 驱动不认 `-std=`，要换 `/std:`。

### 4.3 版本与归档

| 包 | 版本 | 标签 |
|---|---|---|
| OpenSSL | 3.5.1 / 3.5.9（新分支） | `v3.5.1-mcpp1` / `v3.5.9-mcpp1` |
| OpenSSL | 3.5.10 / 4.1.1 | `v3.5.10-mcpp2` / `v4.1.1-mcpp2` |
| libmysqlclient | 8.4.6 | `v8.4.6-mcpp1` |
| Connector/C++ | 26.7.0 | `v26.7.0-mcpp1` |

都用新标签和新文件名，旧资产保留不删。GitCode 同步镜像。OpenSSL 归档顶层目录仍是 `openssl-<ver>/`。3.5.1 和 3.5.9 要单独过一遍生成工具（现在只在 3.5.10、4.1.1 上跑过）。

### 4.4 索引描述符

三个描述符都变成 Form A，只剩版本、URL、sha256：`install()`、`LEGACY_TOML`、内联 `mcpp = {…}`、perl / make / cmake / ninja 依赖全部删除。

## 5. 任务与依赖

每个仓库一个 PR，含 Windows。

| 任务 | 内容 | 依赖 | 验收 |
|---|---|---|---|
| **T0** | 实验：已装过旧包（三个钩子版）的机器上，描述符换 URL / sha256 后 mcpp 的行为 | — | C5 有结论。若报错或装出混合目录，停下重新设计 |
| T1 | OpenSSL 生成工具支持 5 份配置与汇编，调度头加架构分支 | — | 5 份都能装配 |
| T2 | `optimized` feature、`gnu11` | T1 | 本机 Linux 通过 |
| T3 | 3.5.1、3.5.9 过生成工具 | T1 | 两个版本能装配 |
| M1 | `libmysqlclient` 仓库：生成工具、模块文件、测试 | — （开发期用已发布的 3.5.10） | Linux 通过 |
| M2 | Connector 仓库：生成工具、预生成 protobuf、命名空间改名、标准防护、`jdbc` | M1 | Linux 通过 |
| T4 | 三个源码仓库的 CI：各平台构建与测试；MySQL 连**真实服务器**（C7）；C++23 / 26 使用者（C8）；OpenSSL 比速度（C2）、比符号（C4），aarch64 用原生 arm runner | T2、T3、M2 | C2–C4、C6–C8 全过 |
| **G1** | **你看 T0 与 T4 的数据，决定是否发布** | T0、T4 | — |
| T5 | 合入源码仓库 PR，发 6 个 release，镜像 GitCode | G1 | 两端 sha256 一致 |
| T6 | 索引 PR：三个描述符改 Form A，删三个钩子；CI 增加汇编是否生效的检查 | T5 | 全部成员三平台通过；从公开索引实装验证 |
| T7 | openssl-m 复核导出审计（`OPENSSL_NO_ASM`、`RC4_INT` 本来就未导出） | T5 | 审计通过；有差异才开 PR |

T0、T1–T3、M1–M2 可以并行起步。T5 起是对外且不易撤回的步骤；之前随时可以停。建两个新仓库是实施开始时的对外动作。

## 6. 风险

| 风险 | 影响 | 处理 |
|---|---|---|
| 已装机器的升级行为不对 | 现有用户构建失败 | T0 最先做 |
| **MySQL 在 Windows 进图编不过** | 该平台装不上。现在靠 MSVC + Ninja + `lib.exe` 合并，进图后编译器和链接方式都变了 | T4 暴露；过不了就停在 G1 报告，不切换 |
| MySQL 或 OpenSSL 汇编在 macOS 编不过 | 同上或性能退步 | 同上 |
| 还有别的"编得过但行为变了"的代码 | 运行时错误 | 按上游标准编（D6）消除语言层差异；C7 真实服务器测试 |
| mcpp 以后不再接受 flags 里的 `-std` | MySQL 构建失败 | 防护编译单元让它明确失败；推动 mcpp 加正式字段 |
| 生成的配置头带入 CI 机器的环境（glibc 版本、可选库） | 别的机器编不过或行为不同 | 关掉可选项探测；对照钩子版在用户侧生成的头逐项检查 |
| 进图后链接全部目标文件，不再按需从归档取 | 程序变大，可能多需要系统库 | T4 记录二进制体积，与钩子版对比 |
| 首次构建要编更多单元 | 第一次构建变慢（以前在安装时编） | T4 记录各平台耗时 |
| 换内容后缓存旧 sha256 的使用者下载校验失败 | 一次性报错 | 新标签、新文件名 |
| 汇编版有只在特定 CPU 上触发的错误 | 运行时错误 | 汇编来自上游 perlasm，与钩子版相同；T4 加 qemu 低端 CPU |
| 没有跑 OpenSSL 上游测试套件 | 漏掉生成错误 | T4 对 `linux-x86_64` 用生成树跑一次 `make test` |

## 7. 决定

已确认（2026-12-22）：

| # | 决定 |
|---|---|
| D1 | 对 OpenSSL 3.5.1、3.5.9、3.5.10、4.1.1 破例换归档，描述符注释里写明 |
| D2 | MySQL 一步做到源码包，不做过渡方案 |
| D3 | 优化级别做成默认 feature `optimized` |
| D4 | 3.5.1 一起换 |

按建议执行（随实施目标一起授权，未单独确认）：

| # | 问题 | 建议 | 理由 |
|---|---|---|---|
| D5 | D1 的破例是否延伸到 `libmysqlclient` 8.4.6、Connector 26.7.0 | **是** | D2 要求无钩子，这两个版本号不变就只能换归档 |
| D6 | 怎样固定 MySQL 的语言标准 | **现在用按文件 `-std=` 加防护单元**，同时给 mcpp 提一个"包级 C++ 标准"的 issue | 实测可用，不用改上游代码。另一条路是打补丁适配 c++23，但无法保证找全运行时语义变化 |

`wellwei.libmysqlclient` 的包名和模块名不变，但归档改从 `mcpplibs/libmysqlclient` 发布，索引 PR 描述里写明。

## 8. 实施记录

### 8.1 T0：已装过旧包的机器

用已发布的 3.5.10 资产做替身实测：

| 情况 | 结果 |
|---|---|
| 描述符换 url / sha256，`revision` 不变 | 已装目录原样复用，不下载 |
| `revision` + 1 | mcpp 打印 `Updating … revision 1 to 2`，整个目录干净替换 |
| 换归档时下载失败 | 旧目录保留 |

结论：每个换归档的版本都要升 `revision`，不会出现混合目录。

### 8.2 与设计的差异

| 项 | 设计 | 实际 |
|---|---|---|
| 生成配置 | 5 份 | 6 份：另加 `generic64`（`no-asm`），给 x86_64 / aarch64 之外的 64 位目标，并作为生成 C 文件与头的基准 |
| 汇编文件位置 | 未定 | `asm/<配置>/`（各配置的同名文件内容不同） |
| riscv64 | 未提 | 已发布的 3.5.10-mcpp1 / 4.1.1-mcpp1 漏装 `.def`，riscv64 编不过；新归档修复 |
| T4 的 `make test` | 跑上游测试套件 | 改为与上游自己的构建比对导出符号、检测到的 CPU 特性（相同）与速度（Linux ≥ 0.9，macOS ≥ 0.85）。musl 目标（aarch64 Linux 默认）下，上游一侧用包的同一个 musl 编译器构建 |
| macOS arm64 速度 | 持平 | SHA-256、RSA、ECDSA 持平；AES-256-GCM 实测为上游构建的 0.89–0.92，原因未定位（符号、汇编、CPU 特性一致）。macOS 虚拟机相邻两次相同程序可差 10% 以上 |
| macOS x86_64 | 列入平台 | mcpp 没有该主机的发布版：配置照常生成并打包，不构建、不测试 |
| MySQL 的语言标准 | D6 | 按文件 `-std=` 加防护单元 |
| libmysqlclient aarch64 | 未提 | 上游 CMake 给全部单元加 `-march=armv8-a+crc`；清单按架构单列目标段，只加在 `.cc` 上（模块接口带 `+crc` 时，clang 拒绝让不带它的使用者导入） |
| Linux aarch64 工具链 | 未提 | mcpp 在 aarch64 Linux 的默认 gcc 目标是 musl；MySQL 两个包只支持 glibc，在那里用 llvm，非 glibc 时给出明确错误 |
| libmysqlclient musl | 未提 | 不支持（配置按 glibc 生成，DNS SRV 用 glibc 的 resolver）；钩子版本同样只支持 glibc |
| curl 的 openkal 声明 | 未提 | 删掉 linux-gnu 的 `not-portable`：它的理由（OpenSSL 由钩子构建）不再成立 |
| llvm 腿 | 未提 | 删掉跳过 MySQL 成员的逻辑：源码包随使用者的标准库编译 |

### 8.3 同批

维护者要求与本批一起做：CI 优化与 `tests/` 目录整理，见 `2026-12-22-index-ci-and-tests-layout-design.md`。

### 8.4 实施中追加

| 项 | 内容 |
|---|---|
| MySQL 模块封装 | `mcpplibs/mysql-connector-cpp-m`（`mcpplibs.mwrap.mysql-connector-cpp` 26.7.0.1）与 `mcpplibs/libmysqlclient-m`（`mcpplibs.mwrap.libmysqlclient` 8.4.6），按 `docs/mwrap.md`。库本体仍是 `compat.mysql-connector-cpp` 与 `wellwei.libmysqlclient`，一个程序里只有一份客户端 |
| 包名写法 | 包名与以包名命名的文件用连字符，模块名与 C++ 命名空间用下划线；已发布的下划线包名不改 |
| Windows 链接 | 上游 `connection_openssl.cc` 以 `#pragma comment(lib, ...)` 要求 `libssl.lib` / `libcrypto.lib`，源码版 OpenSSL 没有这两个文件。打包时删掉，发 `26.7.0-mcpp2` |
| `xapi.h` 与 GCC | 头文件在 `extern "C"` 内包含 C 标准头，与 `import` 同一文件时 GCC 报链接语言冲突。封装用 mcpp `patches` 处理，不改上游与 compat 包 |
| macOS | 两个封装的 macOS workflow 因没有 runner 未运行，未验证；按维护者决定不阻塞合入 |
