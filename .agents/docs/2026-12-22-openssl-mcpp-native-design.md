# compat.openssl 的 mcpp 原生分发：`mcpplibs/openssl` 仓库、3.5.10 / 4.1.1 与 openssl-m 多版本

> 日期：2026-12-22　状态：**已实施并合入**（实施记录见 §15；下文 §0–§14 是实施前的设计原文）
> **阅读顺序：先读 §11（v3 修订，取代 §0.4、§0.7、§6.4、§8 的 P2、§9 的部分行与 D3、D7），再读 §12（实施拆分与任务依赖）与 §13（多视角自审）。** §1–§10 是 v2 的原文，凡被取代处都有指向 §11 的标注。
> 关联：mcpp-index #1129（开放）、#1126（已关闭）、`mcpplibs/openssl-m` `mwrap-3.5.9`
> 原型与实测数据见附录 A；未验证的部分见 §3.2 与 §10，不要把它们当成结论。
>
> **v2 相对 v1 的修订**（同日，讨论之后）：
> 1. `compat.openssl-host` 保留，但改成**薄包**：从同一个发布包出发，用生成的 `CMakeLists.txt` 构建，约 40 行钩子取代 #1129 的 618 行（§6.4，F19）。
> 2. 不再建议先合缩小版 #1129。新 PR 一次覆盖它的全部功能需求（§9）。
> 3. 新增 §5.8：feature 能控制什么、不能控制什么，附实测（F16–F18、F21）。
> 4. **更正 v1 的一处错误**：v1 说"manifest 没有按架构的钩子，所以汇编要用 `build.mcpp`"。实测 triple 选择器 `[target.<triple>.build]` 可以按架构带 `sources` 与 `cflags`（F21），汇编阶段不需要 `build.mcpp`。
> 5. §5.5 的 manifest 草案里，系统库改用 `[runtime] libraries`（provider-neutral 链接意图），不再写 `ldflags` 的 `-l`：#1129 的 `7e7adccf` 修的正是 MSVC 方言下的 GNU 风格链接参数。
> 6. 撤回 v1 的"建库与 CN 镜像需要组织写权限"：`gitany` 可以做（`docs/cn-mirror.md`）；但 `gitany repo create` 只建空仓库，保留 fork 关系要用 GitHub API（§5.1）。
> **v3 相对 v2 的修订**（同日，讨论 MySQL 使用侧之后；细节见 §11）：
> 1. **`compat.openssl-host` 取消。** 需要物理 OpenSSL 归档的只有两个 MySQL 包的安装期 CMake 钩子；让 3.5.9 保持现状，它们就不需要任何改动。
> 2. **撤回 v2 的"3.5.9 保 key、换字节、`revision = 2`"**：它违反索引的不可变策略（已发布版本的 sha256 配对不变）。改为索引里已有的范式：Form A + `install()` 给旧版本写 manifest（`pkgs/c/cmdline.lua`、`pkgs/m/marzer.tomlplusplus.lua`）。3.5.9 / 3.5.1 的 URL、sha256 与行为都不变，3.5.10 / 4.1.1 来自 fork 发布包。
> 3. 新增 §11.4 的"同一身份内的 pin 阶梯"风险（R15）与 §11.3 的布局风险（R16）。
> 4. MySQL 重构成为独立轨道（§12 的 WS-M），不在 OpenSSL 的关键路径上。
> 5. 新增 §12（任务拆分与依赖）、§13（多视角自审，含自审后改了什么）。

## 0. 结论

1. **把 OpenSSL 做成一个 mcpp 工程**：新仓库 `mcpplibs/openssl`，根目录一个 `mcpp.toml`，索引侧改成 Form A（`mcpp = "*/mcpp.toml"`）。包身份仍是 `compat.openssl`，现有消费者的写法不变。
2. **源码构建，不做预构建。** OpenSSL 是纯 C，在消费者的工具链里编译，所以 glibc / musl / macOS / Windows、x86_64 / aarch64 共用一份源码。预构建要覆盖 OS × 架构 × libc × CRT 的矩阵，而且正是 main 上 `setcontext` 链接失败的来源。
3. **生成物入库，用户机器零 perl / make / VS。** OpenSSL 的 Configure 生成的 266 个文件（共 4.0 MB）只取决于（上游版本，选项，平台）。在发布 CI 里生成一次，随源码包发布。这是 `compat.boringssl` 能做到"零钩子"的同一个原因——它的上游自带了生成物。
4. **版本：** 3.5.10（LTS，默认线）、4.1.1（显式选择）；3.5.9 保留 key（所有现有消费者 pin 的是它），字节换成新包、`revision` 加一。4.0.x 不发布。
   > **v3 取代**：3.5.9 / 3.5.1 的字节与行为都不变（违反不可变策略的"换字节"撤回），见 §11.2–§11.3。
5. **汇编分两阶段。** 阶段 1 是 `no-asm`，与 #1129 同一个取舍，但要明说：本机实测 AES-256-GCM 慢约 42 倍（§3.1）。阶段 2 用 perlasm 产物做 `asm` feature，按 triple 选源（F21，不需要 `build.mcpp`）。
6. **openssl-m：** 每条上游线一个维护分支（`main` 跟 4.1，`release/3.5` 跟 3.5），发布 `mcpplibs.mwrap.openssl@3.5.10` 与 `@4.1.1`。
7. > **v3 取代：`compat.openssl-host` 取消，见 §11。** 以下是 v2 的原文。
   **`compat.openssl-host` 仍需要，但退化成薄包。** 两个 MySQL 包在 `install()` 里跑外部 CMake，要装好的 `include/` + `lib/libssl.a libcrypto.a`；图内的 `compat.openssl` 在消费者构建时才编译，MySQL 安装时它还不存在。feature 帮不上（`install()` 不看 feature）。所以保留一个只为安装期服务的包，但它从**同一个发布包**出发，用生成的 `CMakeLists.txt` 构建（原型 7 秒，F19），不再有第二份 OpenSSL 的构建定义。MySQL 包的 mcpp 层依赖保持 `compat.openssl`，host 归档只给安装期的 CMake 看，不进最终链接（§6.4）。
8. **feature 只留给 `asm`。** 版本是 key 不是 feature；`no-*` 之类的 Configure 选项写进了生成的头，是 profile 不是 feature；host 是安装期问题，feature 够不着（§5.8）。
9. **PR：** #1129 不再作为载体，也不先合缩小版——它的 `openssl-host` 是 618 行的旧钩子，马上会被薄包替换，先合只会让 MySQL + TLS 用户在过渡期多编一份。新 PR 一次覆盖它的全部功能需求，并带走它的经验（§9 逐项对应）。

## 1. 背景

main 上的 `compat.openssl`：`install()` 里跑 OpenSSL 自己的 Perl Configure 和 GNU Make，产出静态库放进安装目录，再由一个只含 anchor 的 TU 把它挂进 mcpp 的构建。Linux/macOS 用 `./config` 自动探测，**带汇编**；Windows 用 `VC-WIN64A` + nmake，**`no-asm`**。已经暴露的问题：

- 归档绑定安装时的 C 库。`provides = {"platform-sdk"}` 的长注释记录了在 openkal（musl）下的 `undefined symbol: setcontext`、`__isoc23_strtol`。
- 没有交叉目标：openssl-m 的 `mcpp.toml` 里写着 "no cross target: no wasm32, no musl/openkal graph"。
- 用户机器要有 perl 和 make，Windows 还要 Strawberry Perl + Visual Studio。安装期构建很慢：Windows CI 里 `compat.openssl-host` 的安装钩子一次约 6 分钟，`libmysqlclient` 成员里装了两次，整个成员 924 s。
- 版本滞后：上游 2026-12-01 发布了 3.5.10 / 4.0.4 / 4.1.1，索引还在 3.5.9。

#1129 的思路是安装时生成、编译留给 mcpp。方向对，但 Windows 回归，并且把 Linux/macOS 一起降成 `no-asm`（§9）。

## 2. 目标与非目标

目标：
- G1 mcpp 原生分发，三个 OS 同一套源码，消费者不需要任何宿主构建工具。
- G2 同时提供 3.5.10 与 4.1.1；一个依赖图里只有一份 OpenSSL（解析器保证，§6.2）。
- G3 openssl-m 跟随这两条线。
- G4 MySQL 两个包的外部 CMake 钩子继续可用。
- G5 为 `asm` 留出路径，不在阶段 1 承诺性能持平。

非目标：不发预构建二进制；不做 FIPS 提供者；不做 32 位 / wasm32 / Android / iOS / FreeBSD（`unix64` 变体可能直接适用，未验证）；不在阶段 1 提供按 `no-*` 选项裁剪的 feature（选项写进 `configuration.h`，不同组合是不同的生成物，不是 additive feature）。

## 3. 事实

### 3.1 已验证（本机，Linux x86_64，32 核；脚本与命令见附录 B）

| # | 事实 | 数据 |
|---|---|---|
| F1 | 上游 tarball 校验和与上游发布的 `.sha256` 一致；3.5.9 与现有描述符一致 | 4.1.1 `cb6a1080…`，3.5.10 `809c7302…`，3.5.9 `603f5602…` |
| F2 | PR 的"读 `configdata.pm` 闭包 + `make build_generated`"对 3.5.9 / 3.5.10 / 4.0.4 / 4.1.1 都能取出源文件集 | 1083 / 1083 / 1097 / 1109 个 TU |
| F3 | 对 4.1.1 **不能原样跑**：4.x 把 `crypto/buildinf.h` 也纳入 `build_generated`，产物只读，脚本随后 `open '>'` 报 `Permission denied`；先 `unlink` 即可 | 脚本第 67 行 |
| F4 | 该脚本**不是幂等的**：对配置头做 `>>` 追加，同一棵树跑两次就有两份 `OPENSSLDIR` 块 | 实测 2 份 vs 1 份 |
| F5 | 生成物：266 个 `.c/.h/.inc`，全部是**新文件**（没有改写任何上游文件），共 4.0 MB；最大 `include/crypto/rsa_params.h` 791 KB | 其中 47 个 `.c` |
| F6 | linux-generic64 与 darwin64-arm64-cc 之间只有 3 个文件不同：`include/openssl/configuration.h`（`OPENSSL_SYS_MACOSX`、`RC4_INT`）、`include/crypto/dso_conf.h`（`DSO_EXTENSION`）、`crypto/buildinf.h`（时间戳） | 266 / 266 同名 |
| F7 | `util/mkbuildinf.pl` 读 `SOURCE_DATE_EPOCH`；固定后 `buildinf.h` 可复现 | 两次独立再生成 1861 个文件逐字节相同 |
| F8 | `VC-WIN64A` 的 Configure 在**非 Windows perl** 上直接拒绝（"This perl implementation doesn't produce Windows like paths"） | 所以 Windows 的配置头变体必须在 Windows runner 上生成 |
| F9 | 手写 `mcpp.toml` 的纯 C 库工程可行：`[build] sources` 列 1109 项，`private_include_dirs` 把私有目录挡在消费者之外 | 消费者编译命令只有 `-I…/include`，没有 `-DOPENSSL_BUILDING_OPENSSL` |
| F10 | 构建通过并运行 TLS 1.3 内存回环握手（协商 `TLSv1.3 / TLS_AES_256_GCM_SHA384`）：glibc（mcpp 默认 GCC 16.1）、`x86_64-linux-musl` 静态可执行、LLVM 23.1.3；`aarch64-linux-musl` 交叉构建通过（未在 x86_64 上运行） | 3.5.10 与 4.1.1 都是 |
| F11 | **4.1.1 与 3.5.10 在 musl 上都需要 `strerror_r` 补丁**（`crypto/o_str.c`）：不补则 `-Wint-conversion` 报错；锚点各自只匹配一次 | #1129 的补丁对 3.5.x 和 4.x 都有效 |
| F12 | 构建耗时：dev 7.0 s（CPU 1m25s）；release 8.6 s（CPU 2m15s）；**第二个项目复用同一份 OpenSSL：1.2 s**（home 的编译单元缓存，2026.11.21.1+；`cl.exe` 的编译不缓存） | 32 核；4 核机器按 CPU 时间约 35 s |
| F13 | `no-asm` 与 `./config` 默认（asm）对比，同一棵 4.1.1，本机有 AES-NI / SHA-NI / AVX2：AES-256-GCM **207 vs 8,780 MB/s（42×）**，ChaCha20-Poly1305 560 vs 3,260（5.8×），SHA-256 451 vs 2,680（5.9×），SHA-512 730 vs 1,180（1.6×） | 两次运行一致 |
| F14 | 现有头文件库消费者对 4.1.1 头文件**编译通过**（`-fsyntax-only`，没有运行）：asio 1.38.2（含 `tlsv12_client`、`sslv23`、`host_name_verification`）、cpp-httplib 0.63.0（SSLClient）、jwt-cpp 0.7.2（HS256 签名与校验） | 对 3.5.9 头文件同样通过 |
| F15 | 4.x 与 3.5 的 API 差异里，我亲手碰到的一条：`X509_get_subject_name` 返回 `const X509_NAME*`。NEWS 另列：ENGINE 移除、固定版本 `*_method()` 移除、`ASN1_STRING` 变不透明 | 其余只来自 NEWS，未逐条验证 |
| F16 | `asm` 与 `no-asm` 的 `include/openssl/configuration.h` **不一样**：有无 `OPENSSL_NO_ASM`，`RC4_INT`（`unsigned char` 对 `unsigned int`，影响公开结构体 `RC4_KEY` 的布局），另有一个 `#ifndef OPENSSL_NO_ASM` 块 | 同一个 4.1.1 上两种配置 diff。所以 asm 不是"加几个源文件"，库与所有消费者必须看到同一份头 |
| F17 | 包自己的 `[build] defines` 与 `cflags` **不会**传给消费者；**feature 的 `defines` 会**同时传给库的 TU、请求它的消费者的 TU，以及一个**没有请求该 feature 的间接依赖**（root → mid → openssl，mid 没请求）的 TU | 探针 `MCPP_PROBE_*`。feature 里写的 `cflags` 在探针里没有出现在任何 TU 的命令行上，不要依赖 |
| F18 | Linux 的 `dl` / `pthread` 可以写成 `[target.'cfg(linux)'.runtime] libraries = ["dl", "pthread"]`，构建并运行通过；`ldflags` 里写 `-l` 是 GNU 拼写 | Windows 的渲染未验证（#1129 的 `7e7adccf` 修的就是 MSVC 方言下的这类问题） |
| F19 | **薄 host 可行**：用 tools 从 `configdata.pm` 分别取 libcrypto 与 libssl 的闭包（libcrypto 1008 个 TU；libssl 的闭包包含全部 1109 个，其中 101 个是 ssl 专属），生成 `CMakeLists.txt`；CMake + Ninja 构建并安装只要 7 s，得到 `include/openssl/*.h`（144 个）与 `lib/libcrypto.a`（11.3 MB）、`lib/libssl.a`（2.4 MB）。再用 `find_package(OpenSSL)` + `-DOPENSSL_ROOT_DIR=<prefix> -DOPENSSL_USE_STATIC_LIBS=ON` 找到 4.1.1，链接并跑通 TLS 1.3 握手，`ldd` 里没有系统 libssl | 没有跑 MySQL 自己的 `ssl.cmake` |
| F20 | MySQL 两个钩子对 OpenSSL 的全部要求：`-DOPENSSL_ROOT_DIR=<compat:openssl 的安装目录> -DOPENSSL_USE_STATIC_LIBS=ON`（`mysql-connector-cpp` 另加 `-DWITH_SSL=`）；`wellwei.libmysqlclient` 的 mcpp 侧 `ldflags` 里还写了 `-Wl,-l:libssl.a,-l:libcrypto.a` | 读描述符所得 |
| F21 | triple 选择器能按架构带 `sources` 与 `cflags`：`[target.x86_64-unknown-linux-gnu.build] sources = ["triple_x86.c"]` 只在 x86_64 上编译，另一个 `aarch64-unknown-linux-gnu` 块里的文件没有编译 | 所以汇编的按架构选源可以直接写在 manifest 里；`cfg(...)` 的谓词词汇是 `os`、`env`、`platform`，没有 `arch`，要列 triple |

### 3.2 未验证

- macOS 与 Windows 上图内编译这份源码（#1129 在 Windows 没有走到编译，在生成阶段就失败了）。
- Windows 的源文件列表是否与 unix 一致、`configuration.h` 的 Windows 变体内容。
- 汇编路径（perlasm 产物、NASM、按架构选源）全部未做。
- curl、ngtcp2、websocket 对 4.x 的编译（这三个我都没有试）。
- MySQL 两个包改成"安装期用 host 归档、链接期用图内 `compat.openssl`"之后，MySQL 自己的 `ssl.cmake` 检查、`libmysqlclient` 去掉 `-l:libssl.a` 之后的链接顺序，三个 OS 上都没有试。
- Windows 上 `[runtime] libraries` 的渲染（MSVC 方言）。
- feature 与 triple 选择器的组合（"只有启用 `asm` 且在 x86_64 上才编译这些 `.S`"）是否能直接写；F17 与 F21 是分别验证的。
- 一个 `compat` 命名空间的 Form A 描述符能否通过本仓库的 lint、`mcpp xpkg` 与站点构建：`pkgs/` 里的 Form A 都不是 `compat`（`tests/check_compat_layout.py` 只管目录，不禁止）。
- 4.0 / 4.1 的上游支持周期（NEWS 只写"feature release"）。

## 4. 总体结构

```
 openssl/openssl  ──tag openssl-3.5.10 / openssl-4.1.1──┐
                                                        ▼
 mcpplibs/openssl (fork)  mcpp/3.5.10, mcpp/4.1.1 分支 = 上游 tag + mcpp 增量
        │ release 工作流：裁剪 + 打包
        ▼
   openssl-<ver>-mcpp<N>.tar.gz   (~5 MiB，上游整包 53 MiB)   GitHub release + GitCode mcpp-res
        │
        ▼
 pkgs/compat/openssl.lua  (Form A: mcpp = "*/mcpp.toml")  ──►  compat.openssl@{3.5.9, 3.5.10, 4.1.1}
        │                                                          │
        │                          asio / httplib / jwt-cpp / websocket / ngtcp2 / curl (消费者)
        ▼
 openssl-m  release/3.5 ──► mcpplibs.mwrap.openssl@3.5.10        main ──► @4.1.1

 compat.openssl-host（薄包：同一个发布包 + 生成的 host/CMakeLists.txt，安装期 cmake+ninja
                      产出 include/ + lib/*.a，只给 MySQL 两个包的外部 CMake 钩子用，不进链接图）
```

## 5. `mcpplibs/openssl` 仓库

### 5.1 形态（决定 D1，需要你确认）

| 选项 | 做法 | 好处 | 代价 |
|---|---|---|---|
| **A（推荐）GitHub fork** | fork `openssl/openssl`；每个发布一个分支 `mcpp/<上游版本>` = 上游 tag + 增量；tag `v<ver>-mcpp<N>` | 补丁是真实提交，`git diff openssl-<ver> v<ver>-mcpp<N>` 就是全部增量；上游对象库共享，不占空间；与你提议的一致 | 上游 `.github/workflows/` 在 fork 里会随 push 触发，增量里要删掉；每个新 tag 重做一次增量 |
| B 独立仓库 + 叠加层 | 仓库里只有工具、补丁、每线的 `mcpp.toml` 模板；CI 按 sha256 拉上游 tarball，叠加后出包 | 仓库很小；升级就是改一行版本与 sha256；没有 fork 的合并问题 | 不是"fork"；增量在 CI 里产生，评审者看不到最终文件 |

两者出来的发布包完全一样。选 A 的前提是遵守两条纪律：① **上游文件不改**（补丁文件在白名单里）；② **增量只有"新增"**（见 §5.3）。默认分支 `mcpp` 只放 README、工具与工作流；每个版本分支用 `git checkout mcpp -- mcpp/` 取工具。如果 fork 的维护成本在头两次升级后明显偏高，退到 B，不影响索引侧。

建库的工具：`gitany repo create` 只建**空**仓库（帮助里的子命令是 `list/create/get/update/delete/archive/set-default`，没有 fork），所以 A 方案里要保留"forked from openssl/openssl"这层来源关系（对一个 TLS 库的供应链说明有价值），用 GitHub 的 fork API（如 `gh repo fork openssl/openssl --org mcpplibs --fork-name openssl`）；B 方案用 `gitany repo create` 即可。CN 镜像仓库与发布资产用 `gitany repo create` + `gitany mirror --plan`（`docs/cn-mirror.md` 的 gitany 工作流，带摘要校验与 `--verify --anonymous`）。凭据在你的 gitany 账户库里，我这边没有，所以这些写操作由你来执行，或者你给出账户名与明确授权。

### 5.2 分支、标签与发布包命名

- 分支 `mcpp/3.5.10`、`mcpp/4.1.1`、`mcpp/3.5.9`（保 key）。
- 标签 `v<上游版本>-mcpp<N>`，N 从 1 起；同一上游版本重新发布（工具修复）N 加一，**标签不移动**。
- 发布包 `openssl-<上游版本>-mcpp<N>.tar.gz`，顶层目录 `openssl-<上游版本>/`；GitCode `mcpp-res/openssl` 的 `<上游版本>` release 下放同名文件（字节相同，sha256 相同）。wayland 已经这样用 `-mcpp4`。
- 包版本 = 上游版本（`3.5.10`、`4.1.1`），N 体现在描述符的 `revision`。

### 5.3 不变量（CI 强制）

| # | 不变量 | 检查 |
|---|---|---|
| I1 | 上游文件不改 | `git diff --name-status <上游 tag>..<mcpp tag>`：除允许清单（`crypto/o_str.c`）外只能是 `A`；`.github/workflows/*` 的 `D` 允许 |
| I2 | 生成可复现 | 从上游 tarball 重新生成，应与 tag 的内容逐字节相同；在 linux / macos / windows 三个 runner 上各自重新生成自己的变体并比对 |
| I3 | 闭包一致 | `mcpp.toml` 的 `sources` 与 `configdata.pm` 闭包相等，且每个文件存在 |
| I4 | 版本一致 | `mcpp.toml` 的 `version` == `opensslv.h` 的 `OPENSSL_VERSION_STR` == tag |
| I5 | 发布包可重建 | 发布工作流从 tag 重建发布包并与已上传的 sha256 比对 |
| I6 | 消费者不泄漏 | 用 `compile_commands.json` 检查消费者 TU 只有 `-I…/include`，没有 `OPENSSL_BUILDING_OPENSSL` |

### 5.4 生成流水线（`mcpp/tools/`）

在 #1129 的 `prepare_sources` 上做五处修改：

1. 下载上游 tarball，校验 `.sha256`，有 `.asc` 时同时验签。
2. `SOURCE_DATE_EPOCH` 固定（F7）；`crypto/buildinf.h` 先 `unlink` 再写（F3）；配置头追加改为幂等（F4）。
3. 用 unix profile（`linux-generic64`）取闭包并 `build_generated`，得到源文件集与 266 个生成物。**不为每个 OS 复制整棵树**：只有 3 个文件随平台变（F6）。
4. 平台变体：`include/openssl/configuration.h` 变成分发头——`#if defined(_WIN32)` 引 `configuration_win64.h`，`#elif defined(__APPLE__)` 引 `configuration_darwin64.h`，否则引 `configuration_unix64.h`；每个变体是对应 profile 的 Configure 原样输出，加上 #1129 已经写好的 `OPENSSLDIR` 默认值块。`dso_conf.h` 同理。Windows 变体在 Windows runner 上用 Strawberry Perl 生成（F8，runner 自带）。
5. 补丁放 `mcpp/patches/`，现在只有一个：`crypto/o_str.c` 的 `strerror_r`（F11）。它在 fork 里是一个真正的提交，也可以顺手向上游提。
6. 同一份闭包再生成 `host/CMakeLists.txt`（给 `compat.openssl-host`，§6.4）：libcrypto 与 libssl 的闭包分开取（libssl 的闭包包含 libcrypto 的全部，所以 libssl.a 只放它专属的那部分，链接顺序 `ssl` 在 `crypto` 之前；`tls_pad.c` 这类被两边共用的文件归 libcrypto）。`mcpp.toml` 的 `sources` 与它出自同一次遍历，所以两个包的源文件集必然一致（I3 一并检查）。

在 `mcpp.toml` 里 `sources` 用显式列表（排序、稳定，评审可 diff），不用 `build.mcpp`：阶段 1 不需要在消费者机器上编译任何宿主程序。

### 5.5 `mcpp.toml` 草案

Linux 部分已按此原型构建并运行（F9、F10）。macOS 与 Windows 块取自 #1129 的 cflags，**未验证**。

```toml
[package]
namespace   = "compat"
name        = "openssl"
version     = "3.5.10"
description = "OpenSSL — TLS/crypto library, native mcpp source distribution"
license     = "Apache-2.0"
repo        = "https://github.com/mcpplibs/openssl"
platforms   = ["linux", "macos", "windows"]

[targets.openssl]
kind = "lib"

[build]
c_standard   = "c11"
include_dirs = [
    "include",                                   # 公开头文件根（也含 internal/ crypto/，见 §10 R9）
    ".", "crypto", "crypto/modes",
    "providers/common/include", "providers/common/include/prov",
    "providers/fips/include", "providers/implementations/include",
]
private_include_dirs = [                         # 本包自己编译用，消费者拿不到
    ".", "crypto", "crypto/modes",
    "providers/common/include", "providers/common/include/prov",
    "providers/fips/include", "providers/implementations/include",
]
cflags  = ["-DOPENSSL_BUILDING_OPENSSL", "-DSTATIC_LEGACY", "-DNDEBUG"]
sources = [ "crypto/aes/aes_cbc.c", "…1083 项（3.5）/ 1109 项（4.1），由 tools 生成…" ]

[target.'cfg(linux)'.build]
cflags  = ["-D_GNU_SOURCE", "-DOPENSSL_PIC", "-DOPENSSL_USE_NODELETE", "-pthread"]
[target.'cfg(linux)'.runtime]                    # 已验证（F18）：链接意图，不写 -l 之类的方言
libraries = ["dl", "pthread"]

[target.'cfg(macos)'.build]                      # 未验证
cflags  = ["-D_DARWIN_C_SOURCE", "-D_REENTRANT", "-DOPENSSL_PIC", "-DL_ENDIAN"]

[target.'cfg(windows)'.build]                    # 未验证
cflags  = ["-DUNICODE", "-D_UNICODE", "-DWIN32_LEAN_AND_MEAN", "-DL_ENDIAN",
           "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE",
           "-D_WINSOCK_DEPRECATED_NO_WARNINGS"]
[target.'cfg(windows)'.runtime]                  # 未验证；用链接意图而不是 ldflags
libraries = ["ws2_32", "crypt32", "advapi32", "user32", "gdi32", "bcrypt"]

[[runtime.deploy]]                               # Apache-2.0 静态链接要带许可
from = "LICENSE.txt"
to   = "licenses/openssl"
```

系统库为什么写成 `[runtime] libraries` 而不是 `ldflags`：`ldflags` 里的 `-lws2_32` 是 GNU 拼写，原生 MSVC 方言下会出错——这是 #1129 的 `7e7adccf`（"render Windows link intent for MSVC"）修的问题，也是 boost-m#19 撞到的问题。`[runtime] libraries` 是平台中立的链接意图，由引擎按目标方言渲染（mcpp 文档 04 §2.11）。另外，包自己的 `[build] cflags` / `defines` 不会传给消费者（F17），所以 `-DOPENSSL_BUILDING_OPENSSL` 这类宏留在库里是安全的。

`private_include_dirs` 解决了 #1129 的一个遗留问题：它把 `openssl/crypto`、`providers/.../prov`（含通用名 `bio.h`）都放进了 `include_dirs`，会泄漏给所有消费者。该键在旧引擎上被忽略、不报错（mcpp 文档 04 §2.3），所以不影响尚未升级的消费者。

### 5.6 CI 矩阵（fork 内）

| 轴 | 内容 |
|---|---|
| Linux x86_64 | mcpp 默认 GCC、`llvm`；`x86_64-linux-musl` 静态（运行）；`aarch64-linux-musl`（构建，可行时 qemu 运行） |
| macOS | arm64（x86_64 视 runner） |
| Windows | `llvm` 与 `msvc` 两条工具链各一次；`cl.exe` 的编译不进缓存（F12），记录耗时 |
| 测试程序 | TLS 1.3 内存回环；SHA-256 / AES-GCM 已知答案；`OpenSSL_version` 与 manifest 一致；I6 |
| 再生成 | linux / macos / windows 各自重新生成并 diff（I2） |
| 上游同步 | 每日扫描 `openssl/openssl` 的发布；有新 tag 时开分支和 PR，附变更摘要 |

### 5.7 汇编（阶段 2，feature `asm`）

`no-asm` 与默认汇编的差距见 F13。路径是**把 perlasm 的输出也当作源码入库**，仍然由消费者的汇编器编译，不是预构建：

- 每个（架构，ABI flavour）一份：x86_64 的 `elf` / `macosx` / `nasm`（Windows 需要 NASM），aarch64 的 `linux64` / `ios64`（macOS）/ `win64`。Configure 用对应的 asm profile 生成，闭包遍历要接受 `.s/.S/.asm`（#1129 的脚本遇到非 `.c` 会 die）。
- **按 triple 选源，直接写在 manifest 里**（F21）：`[target.x86_64-unknown-linux-gnu.build] sources = [...]`，再按 `x86_64-unknown-linux-musl`、`aarch64-apple-darwin`、`x86_64-pc-windows-msvc` 等逐个列出，由 tools 生成。`OPENSSL_BN_ASM_MONT`、`AES_ASM` 等宏取自 `configdata` 的 `lib_defines`，写在同一个 triple 块的 `cflags` 里。**不需要 `build.mcpp`**（v1 说要用，是错的；`mcpplibs/libglvnd` 用 `build.mcpp` 选 GLdispatch 的桩，是因为那时的认识，不是必须）。
- **头必须一致**（F16）：`asm` 与 `no-asm` 的 `configuration.h` 不同。分发头用 **`MCPP_OPENSSL_ASM`** 加架构宏选变体：`#if defined(MCPP_OPENSSL_ASM) && defined(__x86_64__)` → asm 变体，否则 → no-asm 变体。`MCPP_OPENSSL_ASM` 由 feature `asm` 的 `defines` 提供——F17 保证库和**所有**依赖方（包括没有请求这个 feature 的）都看得到它。不要用库自己的 `[build] defines` / `cflags` 切换：它们到不了消费者，库与消费者会各看一份头（`RC4_KEY` 的布局就不同）。
- **未验证**：feature 与 triple 选择器的组合（"只有启用 `asm` 且在 x86_64 上才编译这些 `.S`"）。若 manifest 不能直接表达，退路是让汇编文件自带保护——`.S` 用 `#ifdef MCPP_OPENSSL_ASM` 包起来，NASM 的 `.asm` 用 `%ifdef`——不论是否启用都编译，未启用时是空 TU（本仓库形态 E 的惯用法）。
- 门槛：每个（架构，OS）上，`asm` 与 `no-asm` 跑同一套已知答案测试，结果一致。

### 5.8 feature 的边界

| 想控制的东西 | 用什么 | 为什么 |
|---|---|---|
| 3.5 与 4.x | **版本 key** | 同一个包的不同版本；解析器保证一个图里只有一份（§6.2）。不可叠加的东西不该是 feature |
| 汇编 | **feature `asm`**（阶段 2，默认开） | 唯一"可叠加"的选项，且头的切换可以由 feature 的 `defines` 同步给所有 TU（F16、F17） |
| `no-*` Configure 选项（zlib / zstd / brotli、comp、legacy、quic、ktls、sctp …） | **profile（另一份生成物）**，不做 feature | 它们写进了 266 个生成文件和 50 多个 `OPENSSL_NO_*`。feature 在依赖图里取并集，而这些组合不可叠加，会变成 2^n 份变体。没有需求就不做；有需求就是另一个发布包 |
| 给外部 CMake 的物理归档 | **单独的 `compat.openssl-host` 包** | `install()` 每个 package@version 只跑一次，与 feature 无关——`wellwei.libmysqlclient` 的 `jdbc` feature 不改变安装期做的事，就是例子；塞进 `compat.openssl` 的 `install()` 会让每个 asio / curl 用户都付安装期构建的成本 |
| 平台系统库 | `[target.*.runtime] libraries` | 平台差异，不是 feature |

有一个要提前知道的语义：feature 取并集，`default-features = false` 只有在图里没有别的边请求默认特性时才生效（`docs/mwrap.md` 的 Features 一节）。所以"保证整个图都是 portable 构建"没有简单手段；这是 `asm` 默认开启前要想清楚的事（R13）。

## 6. 索引侧

### 6.1 `pkgs/compat/openssl.lua`（Form A）

```lua
package = {
    spec = "1", namespace = "compat", name = "openssl",
    description = "OpenSSL — TLS/crypto library, native mcpp source distribution",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/openssl",
    type = "package",
    -- extensions.autoupdate：tag 序列 "v${version}-mcpp1"，与 updater 对齐后再写
    xpm = {
        linux = {
            ["4.1.1"]  = { url = { GLOBAL = ".../releases/download/v4.1.1-mcpp1/openssl-4.1.1-mcpp1.tar.gz",
                                   CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/4.1.1/openssl-4.1.1-mcpp1.tar.gz" },
                           sha256 = "<发布包的 sha256>" },
            ["3.5.10"] = { … },
            ["3.5.9"]  = { … revision = 2 },   -- 新字节，key 不变
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = "*/mcpp.toml",
}
```

相对 main：去掉 `xim:perl` / `xim:make` / `xim:glibc` / `xim:linux-headers` 依赖；去掉 `provides = {"platform-sdk"}`（不再绑定宿主 libc）；没有 `install()`。第一个 `compat` 命名空间的 Form A，落地前先在草稿描述符上跑 lint、`mcpp xpkg` 与站点构建（§3.2）。

### 6.2 版本策略与解析语义

mcpp 文档 05（依赖）写明：

- 一个裸版本等于已发布的 key 时**精确寻址**，否则按 caret 解析。所以消费者写的 `compat.openssl = "3.5.9"` 只要 3.5.9 仍是已发布的 key，就不会漂到 3.5.10 或 4.x。（若将来撤掉 3.5.9，它会变成 `^3.5.9` → 3.5.10，仍不会到 4.x。）
- 两个请求者要同一个身份的不同版本，约束按 SemVer **取交集**，无解就**拒绝并点名两个请求者**。所以"一个依赖图里只有一份 OpenSSL"由解析器保证，不是约定；用 4.1.1 的项目同时依赖只接受 3.5.x 的包（如 mwrap.grpc）会得到明确的错误，而不是两份符号冲突。

所以：**现有 pin 一个都不用动**；3.5.9 → 3.5.10 是逐个消费者的小 PR；4.x 由消费者显式选择。

建议发布集合：`3.5.9`（保 key）、`3.5.10`、`4.1.1`。`3.5.1` 没有消费者 pin（决定 D3：退役还是也发一份）。4.0.4 不发（4.1 已发布，除非有人要）。

### 6.3 消费者

| 消费者 | 方式 | 现 pin | 对 4.1.1 的证据 |
|---|---|---|---|
| `chriskohlhoff.asio` | feature `ssl` | `"3.5.9"` | 头文件编译通过（F14） |
| `compat.httplib` | feature `tls` | `"3.5.9"` | 头文件编译通过（F14） |
| `compat.jwt-cpp` | 恒依赖 | `"3.5.9"` | 头文件编译通过（F14） |
| `compat.websocket` | feature | `"3.5.9"` | 未测 |
| `compat.ngtcp2` | feature `openssl` | `"3.5.9"` | 未测（C 库，QUIC API） |
| `compat.curl` | feature，仅 linux/macos（Windows 用 Schannel） | `"3.5.9"` | 未测（4.0 移除了 ENGINE，curl 的 OpenSSL 后端是否受影响要编过才知道） |
| `compat.mysql-connector-cpp`、`wellwei.libmysqlclient` | 外部 CMake 钩子 | `"3.5.9"` | 留在 3.5.x（走 `compat.openssl-host`）；MySQL 8.4 对 OpenSSL 4 的支持未知 |
| `mcpplibs.mwrap.openssl`、`mcpplibs.mwrap.grpc 1.83.0.1` | 外部仓库 | 3.5.x | 见 §7 |

4.x 阶段 2 的动作：在 `tests/examples/` 里为 4.1.1 加一个独立成员，逐个把"未测"的消费者换成 4.1.1 编一遍，能过的在各自描述符里放宽到接受 4.x；过不了的在描述符注释里写明原因。**不重指任何现有消费者。**

### 6.4 `compat.openssl-host`

> **v3：本节被 §11 取代，`compat.openssl-host` 不再建。** 保留原文是为了记录 F19 的原型数据，以及 MySQL 将来真的需要"新版 OpenSSL 的物理归档"时的一条备选（§11.6）。

**还需要吗？需要一个安装期的包，但不需要第二份 OpenSSL 的构建定义。**

- 为什么不能并进 `compat.openssl`：MySQL 的两个包在 `install()` 里跑外部 CMake，要的是装好的 `include/` + `lib/libssl.a libcrypto.a`（F20）。图内的 `compat.openssl` 在**消费者构建时**才由 mcpp 编译，MySQL 安装的时候它还不存在（`docs/package-types.md`：包的源码在消费者构建时编译，别的包安装时没有任何产物）。feature 桥接不了这两个时刻（§5.8）。把物理归档的构建放进 `compat.openssl` 的 `install()`，则每个 asio / curl 用户都要付安装期构建的代价，这正是现状要消除的。
- 为什么能变薄：发布包里带一份由 tools 生成的 `host/CMakeLists.txt`（libcrypto 1008 个 TU，libssl 101 个专属 TU，F19）。`compat.openssl-host` 与 `compat.openssl` 指向**同一个发布包**，`install()` 只做 `cmake -G Ninja` → build → install 到安装目录。不下载第二份上游 tarball，不要 perl / make，同一份补丁与生成物，所以两个包的 OpenSSL 必然相同。约 40 行取代 #1129 的 618 行。原型：构建加安装 7 s，`find_package(OpenSSL)` 找到并链接成功（F19）。
- 依赖：`xim:cmake`，Windows 再加 `xim:ninja`（MySQL 两个包已经依赖它们）。
- 继承 #1129 的经验：Linux 上显式解析原生 gcc、binutils、glibc sysroot（`xim:gcc@16.1.0`、`xim:binutils@2.47`、`xim:glibc`、`xim:linux-headers`，见它的 `cc_override()`），避免装了交叉编译器之后 `gcc` shim 指向交叉工具链；macOS 用 `/usr/bin/cc`；Windows 经 vcvars。保留它"失败时把日志尾部打出来"的 `run()`。
- **与 #1129 的一个关键区别**：MySQL 包的 **mcpp 层依赖保持 `compat.openssl`**（图内），只把 **xpm 安装期依赖**从 `compat:openssl@3.5.9` 换成 `compat:openssl-host@3.5.9`，钩子里的 `install_dir` 同步换。这样最终链接的 OpenSSL 是图内那一份——版本由解析器统一，musl 与交叉也走同一份——host 归档只在安装期给 CMake 看，不会被链进用户程序。#1129 把 mcpp 层依赖也指向了 host，host 归档与图内的 OpenSSL 会出现在同一次链接里。
- 代价与风险：`wellwei.libmysqlclient` 的 `ldflags` 里 `-Wl,-l:libssl.a,-l:libcrypto.a` 要去掉（图内是对象，没有这两个归档）；链接顺序、MySQL 自己的 `ssl.cmake` 检查都**没有验证过**（§3.2）。验证办法就是 P2 里这两个成员在三个 OS 上跑。**若失败，回退到 #1129 的做法**（mcpp 层依赖也指向 host），其余设计不变。
- 版本：host 与 MySQL 钩子沿用 `3.5.x`。MySQL 包 pin 的是精确 key，一个用 4.1.1 的图再依赖 MySQL，会被解析器拒绝并点名两个请求者（§6.2）——这是正确的行为。
- 不需要 `provides = {"platform-sdk"}`：它不进入链接图。

### 6.5 测试

- `tests/examples/openssl`：现有断言写死 `MAJOR == 3 && MINOR == 5`，改成按版本；默认成员测 3.5.10。
- 新增 `tests/examples/openssl-4`（4.1.1）。
- `every-listed-version` 会对描述符里每个版本各跑一次；3.5.9 / 3.5.10 / 4.1.1 都进去。
- 保留 `asio-ssl`、`jwt-cpp`、`httplib-tls`、`ngtcp2-openssl` 等成员不动，它们就是对 3.5.9 key 的回归。

## 7. openssl-m 多版本

现状：一个 manifest（`version = "3.5.9"`，`compat.openssl = "3.5.9"`），`src/surface.tsv` 25,677 行（`tools/surface.py` 用 clang 读头文件得到），`build.mcpp` 渲染三个模块，发布 tag `mwrap-3.5.9`，资产 `openssl-m-3.5.9.tar.gz`。

mwrap 规范（`docs/mwrap.md` "Versions"）：包版本 = 上游版本，至多再加一位数字修订（`3.5.10`、`3.5.10.1`）；tag 序列 `mwrap-${version}`，不移动。

设计：

- **每条线一个维护分支**：`main` 跟 4.1，`release/3.5` 跟 3.5。因为 manifest 里的 `version` 与 `compat.openssl` 依赖是静态的，一个 manifest 只能发一个版本；两条线的模块表面也不同（`const` 变更、被移除与新增的 API、ECH、DTLS 1.3），`surface.tsv`、`include/mwrap/openssl/macros.hpp` 与测试都是线内数据。
- 共用的部分（`build.mcpp`、`tools/`、`templates/`）改在 `main`，回合到 `release/3.5`。
- `tools/surface.py` 现在从"compat.openssl 安装出来的头文件"找头；新包的头文件在包目录的 `include/` 下，发现逻辑要调整（或用已有的 `MWRAP_OPENSSL_INCLUDE`）。
- 测试按 `OPENSSL_VERSION_MAJOR` 条件化。
- 发布：`mwrap-3.5.10`（`release/3.5`）、`mwrap-4.1.1`（`main`），索引的 `pkgs/mwrap/openssl.lua` 加两个 key。
- **索引 CI 要显式写版本**：`docs/mwrap.md` 说 `--package mcpplibs.mwrap.openssl` 不带版本时测"最新的数字版本"，加了 4.1.1 以后这一步就不再测 3.5.x，需要另写一步 `--package mcpplibs.mwrap.openssl@3.5.10`。
- `mcpplibs.mwrap.grpc 1.83.0.1` 与 openssl-m 链接同一份 OpenSSL（`pkgs/mwrap/openssl.lua` 的注释）。grpc-m 对 `compat.openssl` 写的约束我没有读过；如果它是 3.5.x，那么与 openssl-m 4.1.1 同图时会被解析器拒绝（§6.2）——这是正确的行为，要同时用 grpc 与 4.x，需要 grpc-m 自己放宽。**P3 之前先读 grpc-m 的 manifest。**
- 有了图内的 `compat.openssl`，wrapper 的"no cross target"注释在 C 库层面不再成立；musl / aarch64 目标是否通过要单独验证（模块编译链，不只是 C 库）。

## 8. 阶段与验收

| 阶段 | 内容 | 验收 |
|---|---|---|
| **P1** | 建 `mcpplibs/openssl`：工具（含 `host/CMakeLists.txt` 生成）、CI、`mcpp/3.5.10`、`mcpp/4.1.1`、`mcpp/3.5.9`；发 `-mcpp1`；CN 镜像（`gitany`） | §5.3 全部不变量；§5.6 矩阵全绿，**包括 macOS 与 Windows 图内编译**；host 的 CMake 构建在三个 OS 上产出 `include/` + `lib/`；`gitany mirror --verify --anonymous` 通过 |
| **P1b**（独立小 PR，随时可做） | 修 `validate.yml` 的日志转储：现在只在 `tests/examples`、`tests/mwrap`、`~/.mcpp/registry` 下找 `mcpp_*_build.log`，而 workspace 的安装日志在 `.mcpp/.xlings/data/xpkgs/...` | 下一次 `install()` 失败时 CI 里能看到日志尾部。#1129 的 Windows 失败就因为这个看不出根因 |
| **P2** | **一个**索引 PR：`compat.openssl` 改成 Form A（`3.5.9` revision 2、`3.5.10`、`4.1.1`）+ 薄 `compat.openssl-host` + 两个 MySQL 包的 xpm 依赖 / 钩子 / `ldflags` + `tests/examples/openssl{,-4}` | 现有全部 OpenSSL 消费者成员在三个 OS 上全绿（含 Windows 的 `mysql-connector-cpp` 两个成员）；lint / `mcpp xpkg` / 站点构建通过；musl 图能链接。它们必须同一个 PR：compat.openssl 一切换，MySQL 就会失去物理归档 |
| **P3** | openssl-m 多版本（先读 grpc-m 对 `compat.openssl` 的约束） | `tests/mwrap/openssl-tls` 在 3.5.10 与 4.1.1 各一步；模板安装验收 |
| **P4** | 汇编：`asm` feature（§5.7、§5.8） | 每个（架构，OS）上 asm 与 no-asm 的已知答案一致；feature × triple 的组合先做一个小实验；默认开启与否单独决定 |
| 持续 | 4.x 消费者逐个放宽；3.5.9 → 3.5.10 的消费者 pin 逐个迁移 | 每个一个小 PR |

v1 里的 P0（先合缩小版 #1129）与 P5（把 host 改成从发布包编译）去掉了：P5 的内容在 P2 里一开始就做，P0 的理由见 §9。

## 9. PR 策略：#1129 不再作为载体，新 PR 覆盖全部需求

> **v3 注：** 下表中 `compat.openssl-host` 一行与 "revision 递增" 一行被 §11.7 取代；其余不变。

**v2 改了 v1 的建议。** v1 建议先把 #1129 缩成 `openssl-host` + MySQL 改指向并单独合入。讨论之后我不再这么建议，原因有二：① 它的 `openssl-host` 是 618 行的旧安装期钩子（Configure + make + perl），而 §6.4 的薄包会在同一个 P2 里替换它——先合一个马上要被替换的东西，只会让同时用 MySQL 与 TLS 类包的用户在过渡期多编一份 OpenSSL；② 它把 MySQL 的 mcpp 层依赖也指向 host，让 host 归档与图内 OpenSSL 在同一次链接里并存（§6.4）。所以 #1129 可以放下，新 PR 直接覆盖它的功能需求。

#1129 的组成、状态（2026-12-22 查询）与在新方案里的去向：

| 部分 | 状态 | 处理 |
|---|---|---|
| `compat.openssl` 改成安装时生成、图内编译（`openssl.lua`，提交 `f863ca96` 与 `7e7adccf`、`7b101c83`） | **Windows 两个分片失败**，5 个成员挂在 `compat.openssl: source preparation failed`（`jwt-cpp`、`openssl`、`asio-ssl`、`ngtcp2-openssl`、`httplib-module-tls`，外加 mwrap 安装模板）；main 的 `validate` 是绿的，所以这是回归。**根因不可见**：CI 的日志转储只在 `tests/examples`、`tests/mwrap`、`~/.mcpp/registry` 下找 `mcpp_*_build.log`，日志实际在 `.mcpp/.xlings/data/xpkgs/...`。另外把 Linux/macOS 也降成 `no-asm`（F13）。macOS 三个分片已全绿 | **不复用**：被 §5–§6 取代 |
| `compat.openssl-host` + 两个 MySQL 改指向（`openssl-host.lua`、`mysql-connector-cpp.lua`、`wellwei.libmysqlclient.lua`） | Linux 与 macOS 绿；Windows 上 `libmysqlclient`（924 s）通过；`mysql-connector-cpp` 两个成员在 Windows 没跑 | **需求保留，实现换掉**：MySQL 仍要物理归档 → 薄 `compat.openssl-host`（§6.4）；它的原生编译器解析与"失败打日志尾"被继承。#1129 的 618 行钩子不合入 |
| `strerror_r` 的 musl 补丁 | 对 3.5.x 与 4.x 都需要（F11） | 变成 fork 里的补丁提交（§5.4 第 5 点） |
| 闭包遍历 + `build_generated` 的生成思路 | 对 3.5 / 4.x 都有效，但有 F3、F4 两处问题 | 进入 fork 的 `tools/`，并在 README 里署名 |

**#1129 每一项功能需求在新方案里的位置**（新 PR 的描述里应当逐项列出，让作者看到他的工作去了哪里）：

| #1129 要解决的 | 新方案里 | 状态 |
|---|---|---|
| `compat.openssl` 在 musl / 交叉目标上可用（boost-m#19 的 Boost.Asio OpenSSL feature 在 ARM64 musl 上撞到的 glibc 绑定钩子） | 图内编译，发布包 + Form A（§5、§6.1）。原型在 `x86_64-linux-musl`、`aarch64-linux-musl` 上构建通过（F10） | OpenSSL 本身验证；Boost.Asio 没试 |
| 原生 MSVC 下的链接参数（`7e7adccf`） | `[runtime] libraries`（§5.5） | Windows 渲染未验证 |
| musl 的 `strerror_r`（OpenSSL 3.5.x） | fork 里的补丁提交；3.5.10 与 4.1.1 都需要（F11） | 已验证 |
| 子进程失败时报错（`7b101c83`）：`install()` 失败只剩一句 `E_INTERNAL`，日志看不到 | 薄 host 钩子保留日志尾部输出；CI 转储路径单独修（P1b） | 方案 |
| MySQL 两个包要物理归档，且不能误选交叉编译器（`ab68933e`） | 薄 `compat.openssl-host`，继承原生编译器解析（§6.4） | Linux 原型验证了 CMake 路径；MySQL 自己的检查没跑 |
| "不在描述符里放上游生成物的快照" | **不同**：新方案把生成物放进**发布包**，不放进描述符。原因是 Windows 的生成需要 Windows perl（F8），安装时生成就必须要求用户机器有 Strawberry Perl + VS；#1129 在这一步失败 | 有意的取舍，见 §5.4 |
| 三个平台统一用 `no-asm` | 阶段 1 同样 `no-asm`，但明说并在阶段 2 恢复（§5.7）。不是 #1129 的本意，但效果相同，要在新 PR 描述里写明 | F13 |
| revision 递增（3.5.9、3.5.1 保留 URL 与 sha256） | 3.5.9 换新字节，`revision = 2`；3.5.1 待定（D3） | 方案 |

**对 #1129 本身的处理**（决定 D6）：

- 现在：在 #1129 上留一条评论——感谢；Windows 的失败与根因不可见（CI 日志转储没有覆盖 `.mcpp/.xlings/data/xpkgs`）；Linux/macOS 被降成 `no-asm`（F13）；新方案与它的逐项对应；邀请作者参与 fork 仓库（Windows 验证、host 钩子）。
- 新 PR 开出来之后：在 #1129 里链接新 PR，说明被取代，关闭。**不要**在作者的分支上直接重写——90% 以上的 diff 都会变，评论里的上下文与新方案无关，而且它依赖尚不存在的 fork release，会长期红。
- 新 PR 的描述里署名致谢：生成思路（闭包遍历 + `build_generated`）、musl 补丁、原生编译器解析都来自 #1129。
- 如果作者愿意，薄 host 钩子与 Windows 验证是最适合他继续做的部分：他有 Windows 上的经验，也最清楚 MySQL 钩子的要求。

**新 PR 要大到什么程度**：描述符侧很小——`compat.openssl`（约 60 行，没有 `install()`）、薄 `compat.openssl-host`（约 60 行）、两个 MySQL 描述符各十几行、两个测试成员。重活在 fork 仓库里，那里有自己的评审与 CI（§5.6）。所以 P2 在索引侧是一个正常大小的 PR；但它**必须等 P1 的发布包与 CN 镜像就位**，并且 CI 里 CN 链接要能解析。

## 10. 风险与待定

| # | 风险 / 问题 | 缓解 / 下一步 |
|---|---|---|
| R1 | Windows 图内编译没有验证（clang 与 cl.exe；`no-asm`；系统库列表） | P1 的门槛；先在 fork CI 里做，不要先发布 |
| R2 | `cl.exe` 的编译不进缓存，MSVC 用户每个项目重编约 1100 个 TU | 记录耗时；若 Windows 默认是 llvm 则影响小，需确认 |
| R3 | 第一个 `compat` Form A，lint / `mcpp xpkg` / 站点行为未知 | P1 之前用草稿描述符 + 本地 asset 先跑一遍 |
| R4 | 重新打包一个 TLS 库的供应链风险 | I1、I2、I5；验证 `.sha256` 与 `.asc`；README 逐项列出增量；发布流程要有第二个人的审核 |
| R5 | 安全发布的响应速度 | 每日扫描 + 自动开 PR；目标是上游发布后一个工作日内出包（**提议，未验证可行**） |
| R6 | 阶段 1 的性能回退：Linux/macOS 相对 main（F13） | 在 README 与描述符注释里明说；P4 恢复；不要等到有人发现 |
| R7 | 生成器依赖 `%unified_info` 内部结构；4.x 已经需要一处改动（F3） | 每次新上游 minor 先过一遍 I2 / I3；CI 能抓到，但要有人看 |
| R8 | 两条线的维护量；4.0 / 4.1 的上游支持周期未核实 | 对照上游的 release policy 再定 4.x 保留多久 |
| R9 | `include_dirs` 里的 `include` 同时含 `internal/` 与 `crypto/`（上游把公开与私有头放在同一个根下），消费者能写 `<internal/...>` | 无通用名冲突，接受；若要收紧，可在发布包里加一个只含 `openssl/` 的转发目录 |
| R10 | 32 位、wasm32、Android、iOS、FreeBSD 不覆盖 | 非目标；`unix64` 变体可能直接适用，有需求再验证并加变体 |
| R11 | 建库与 CN 镜像的写操作需要凭据 | `gitany` 可以做（建库 `gitany repo create`，镜像 `gitany mirror --plan`，先 `--dry-run`，再 `--verify --anonymous`）；`gitany` 没有 fork 子命令，保留 fork 关系用 GitHub API。凭据在你那边，由你执行或明确授权。这不是阻塞项 |
| R12 | **（v3 取消：host 不再建，MySQL 不改，见 §11）** MySQL 两个包"安装期 host、链接期图内"的新接线没有验证过（`ssl.cmake` 检查、去掉 `-l:libssl.a` 后的链接顺序） | P2 的验收就是这两个成员在三个 OS 上全绿；失败则回退到 #1129 的接法（mcpp 层依赖也指向 host），其余设计不变 |
| R13 | feature 取并集：`asm` 默认开启后，没有简单手段保证整个图都是 `no-asm`（`default-features = false` 只在没有别的边请求默认特性时生效） | P4 之前想清楚：要不要提供一个反向的约束手段，或者承认"asm 开启与否是图级共识，有人要求 portable 就写在根 manifest 里" |
| R14 | feature × triple 的组合、`.S` / NASM 的保护写法未验证 | P4 先做小实验（§5.7），不行就用文件自带保护的空 TU |

待你确认：

- **D1** 仓库形态：A（fork）还是 B（叠加层）。
- **D2** 阶段 1 接受 `no-asm` 吗？还是汇编（P4）要先于切换？
- **D3** ~~3.5.1 退役还是也发一份；3.5.9 保 key 并换字节是否接受（`revision = 2`）~~ → **v3 改为 §11.3 的方案 D3-d**：3.5.9 / 3.5.1 的字节与行为不变，新版本来自 fork。需要你确认，并以 S1（§12 A1）为闸门。
- **D4** 4.x 只做显式选择，4.0.x 不发。
- **D5** openssl-m 的分支方式（`main` 跟 4.1，`release/3.5`）。
- **D6** #1129：放下，新 PR 覆盖（§9）。现在就在 #1129 上留评论，还是等新 PR 开出来再一起处理？
- **D7** ~~MySQL 两个包的 mcpp 层依赖保持 `compat.openssl`，只有安装期依赖换成 host~~ → **v3 取消**：MySQL 不改，host 不建（§11.3、§11.6）。
- **D8** 建库（fork）与 CN 镜像由谁、用哪个 `gitany` 账户执行？

## 附录 A：实测环境与数据

- 机器：Linux 6.8，32 核；mcpp 2026.12.13.2（默认 GCC 16.1.0；另用 `llvm@23.1.3`、`x86_64-linux-musl`、`aarch64-linux-musl`）。
- 原型：把生成并裁剪后的树（`crypto ssl providers include` 里的 `.c/.h/.inc`，约 28 MB 未压缩 / 5.0 MiB gz）放进一个包目录，写 `mcpp.toml`；消费者是一个 `[dependencies] compat.openssl = { path = "../lib" }` 的小项目，源码是 TLS 1.3 内存回环（自签 P-256 证书）。
- 耗时（3.5.10 与 4.1.1 相近）：glibc dev 6.6–7.0 s；musl 静态 3.2–5.8 s；aarch64-musl 6.3–6.7 s；llvm 4.8 s；release 8.6 s；第二个项目 1.2 s。
- 吞吐（F13）：同一棵 4.1.1，`./config` 默认（带汇编）与 `no-asm` 各编一份静态库，对 1 MiB 缓冲循环 1 秒；两次运行一致。基准程序第一版有一个缓冲区大小的优先级错误（`1<<20+32`），修正后重测，上表是修正后的数据。
- 上游 tarball：3.5.10 / 4.1.1 / 3.5.9 的 sha256 与上游发布的 `.sha256` 文件一致。
- 以上都发生在 agent 的沙箱里（`/tmp/ossl-lab`、`/tmp/ossl-proto*`），不是你的机器。沙箱里 PATH 上的 gcc 头文件与链接到的 libc 不匹配，所以不经 mcpp 的手工编译（F2 的生成、F13 的吞吐对比、F14 的头文件检查）改用了 `/usr/bin/gcc`；F9–F12 的构建都走 mcpp 自己的工具链，不受影响。

## 附录 B：复现

```bash
# 生成（每个版本一遍；PR 的 prepare_sources 加 unlink 与固定日期）
V=4.1.1
curl -fsSLO https://github.com/openssl/openssl/releases/download/openssl-$V/openssl-$V.tar.gz{,.sha256}
sha256sum -c openssl-$V.tar.gz.sha256 && tar xzf openssl-$V.tar.gz && cd openssl-$V
SOURCE_DATE_EPOCH=0 perl Configure linux-generic64 no-shared no-dso no-tests no-apps no-engine no-asm --libdir=lib
SOURCE_DATE_EPOCH=0 perl mcpp_prepare.pl "$(command -v make)"      # = #1129 的 prepare_sources，见 F3、F4

# 裁剪 + manifest（sources 取自 mcpp_sources/*.c 里的 #include "../<file>"）
#   crypto ssl providers include 下的 *.c *.h *.inc（排除 *.in），加 LICENSE.txt 与 mcpp.toml
# musl：crypto/o_str.c 两处替换
#   '#elif defined(_GNU_SOURCE)'                  -> '#elif defined(_GNU_SOURCE) && defined(__GLIBC__)'
#   '#elif (defined(_POSIX_C_SOURCE)'             -> '#elif defined(_GNU_SOURCE) || (defined(_POSIX_C_SOURCE)'

# 薄 host（F19）：每个库各自的闭包，和 prepare_sources 的 visit() 同一个遍历，但 %visited 分开
#   use configdata;  visit('libcrypto') → 1008 个 .c；visit('libssl') → 1109 个（含 libcrypto 的全部）
#   CMakeLists.txt：libcrypto = 前者；libssl = 后者减去前者的 101 个；
#   include 目录与 -D 同 §5.5，install(TARGETS … ARCHIVE DESTINATION lib) + install(DIRECTORY include/openssl …)
cmake -S src -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_COMPILER=<原生 cc> -DCMAKE_INSTALL_PREFIX=<prefix>
cmake --build build && cmake --install build                 # 7 s（32 核）
#   MySQL 式验证：一个 find_package(OpenSSL REQUIRED) 的小工程
cmake -S consumer -B b -G Ninja -DOPENSSL_ROOT_DIR=<prefix> -DOPENSSL_USE_STATIC_LIBS=ON

# feature 与 triple 的探针（F17、F21）：在包的 mcpp.toml 里加
#   [build] defines = ["MCPP_PROBE_BUILD=1"]                         → 只在库的 TU 上
#   [features] probe = { defines = ["MCPP_PROBE_FEATURE=1"] }        → 库、请求者、未请求的间接依赖的 TU 上都有
#   [target.x86_64-unknown-linux-gnu.build] sources = ["x.c"]        → 只在匹配的 triple 上编译
# 然后读 compile_commands.json（`target/<triple>/<hash>/compile_commands.json`）里各 TU 的 -D。

# 构建与运行
mcpp build                                  # glibc
mcpp build --target x86_64-linux-musl       # 静态可执行
mcpp build --target aarch64-linux-musl      # 交叉（x86_64 上不能运行）
mcpp build --toolchain llvm@23.1.3
```

---

# v3 补充（2026-12-22，讨论 MySQL 使用侧之后）

## 11. 根因在 MySQL 使用侧；3.5.9 与 host 的处理

### 11.1 根因

`compat.openssl-host`（v2 的薄包、#1129 的 618 行钩子）只为一件事存在：**两个 MySQL 包在 `install()` 里调宿主 CMake，安装时磁盘上必须已有 OpenSSL 的 `include/` 与 `lib/libssl.a libcrypto.a`。**

- `wellwei.libmysqlclient`、`compat.mysql-connector-cpp` 的 xpm 依赖是 `compat:openssl@3.5.9`，钩子用 `pkginfo.install_dir("compat:openssl", "3.5.9")` 读它的目录（另有硬编码回退 `compat-x-openssl/3.5.9`）。
- 图内的 Form A 包在**消费者构建时**才编译，别的包安装时它不存在。所以 OpenSSL 一旦变成源码包，这两个钩子就找不到东西。
- `compat.libmysqlclient` 在 #1075 之前是 in-graph 的 Form A（git 历史可查），当时没有这个耦合。#1075 把它换成了宿主 CMake 安装，耦合由此产生。
- 范围很小：带 `install()` 的 54 个描述符里，驱动 CMake 的只有 4 个；三个声明 `platform-sdk` 的是 libsystemd、libssh2、openssl，MySQL 两个包不在其中。

结论：**物理归档不是 OpenSSL 的需求，是 MySQL 安装方式的需求。** 解法应当在 MySQL 一侧，不应当为它在 OpenSSL 一侧新增一个永久身份。

MySQL 两个包的规范性问题（功能上都能用，CI 三平台跑过三个示例；这里批评的是模型）：

| # | 问题 | 依据 | 归属 |
|---|---|---|---|
| 1 | 依赖走安装边而不是图边。`install_dir` 读兄弟包是仓库认可的做法（`tests/check_cross_package_refs.lua` 就是为它写的），但只对物理包有效，这是 OpenSSL 无法变成源码包的原因 | 两个描述符 | M2 |
| 2 | OpenSSL 在两层都精确写死 `3.5.9`（xpm `deps` 与 mcpp `deps`）。mcpp 把等于已发布 key 的裸版本当精确匹配，两个请求方取交集，无解即拒绝；将来图里任何包要 3.5.10 / 4.1.1 都与它冲突（见 R15） | `deps = {["compat.openssl"]="3.5.9"}` | M1 / M4 |
| 3 | 依赖宿主工具链却没声明 `platform-sdk`：写死 `/usr/bin/cc`、`/usr/bin/c++`，Windows 靠 vswhere 找 VS | libmysqlclient.lua:81、:97 | M1 |
| 4 | 链接意图写成 GNU 专用 ldflags：`-l:libmysqlclient.a`、`-Wl,-l:libssl.a,-l:libcrypto.a`，Windows 另写 `-ldnsapi -lsecur32 …`。OpenSSL 的链接被抄进了 MySQL 的 ldflags，应当是 `[runtime] libraries` 这种与提供方无关的意图（§5.5 的同一条经验） | libmysqlclient.lua:34–41 | M2 |
| 5 | 按 C++ ABI 拆成 libstdc++ / libc++ 两条分支（`requires = c++-abi=…`），产物与某个编译器绑定。in-graph 用消费者自己的编译器，这条限制消失 | libmysqlclient.lua:32、:37 | M2 |
| 6 | Connector 把自带的 protobuf、zlib、zstd、lz4 用归档工具合并进一个 `.a`，违背索引"复用已有包、不编译 vendored 副本"的约定（`compat.eui-neo` 的 `3rd/` 就是这样处理的）。同图里再有 `compat.zlib` / `compat.protobuf` 时有符号重复的风险——**我没有实测** | 2026-12-17 文档；`descriptor-examples.md:35` | M3 |
| 7 | 5 处源码 / CMake 字符串补丁写在 Lua 钩子里，上游升级时可能悄悄失效；补丁应在源码资产里，可 review、可 diff | mysql-connector-cpp.lua | M1 |
| 8 | 版本耦合靠文档约定："升级客户端时要同步调整 JDBC 版本头的 `MYSQL_VERSION` / `MYSQL_NUM_VERSION`"、"升级 Connector 时需核对这些目标的名称"，没有检查强制 | 2026-12-17 文档 | M1 |
| 9 | 安装时重命名模块：模块身份由钩子产生，不是 checked-in 的源码 | libmysqlclient 钩子 | M2 |
| 10 | `pkgs/compat/` 下的 Connector 依赖 `pkgs/w/` 下的个人包 `wellwei.libmysqlclient`。有无明确规则**我没有查到**，只能说值得确认 | pkgs 布局 | 待确认 |

### 11.2 两处更正（我自己的）

1. **v2 的"3.5.9 保 key、换字节、`revision = 2`"违反索引的不可变策略。**
   `.agents/docs/2026-06-03-capability-runtime-metadata.md` §4：已发布的 `name@version` 与 sha256 的配对不再变化，修复以新版本发布；唯一先例 imgui 0.0.1 被明确写成"一次性例外"。`docs/cn-mirror.md` 规定 `revision` 用于载荷字节不变的情形（update guard 拒绝没有 revision 的 url 变更）。`docs/repository-and-schema.md`：已发布版本不移除。
2. **上一条回复里的"3.5.9 完全不动，新版本走 Form A"，在同一个描述符里按字面做不到。** `mcpp` 是描述符的**包级**字段：模板里它写在 `xpm` 之外、只有一个值（`docs/package-types.md`），对所有版本生效；而 3.5.9 的上游 tarball 里没有 `mcpp.toml`。我没有找到按版本区分 `mcpp` 的写法，也没有试过。

### 11.3 方案 D3-d：Form A + `install()` 给旧版本写 manifest

索引里已有这个范式：

- `pkgs/c/cmdline.lua`：上游从 0.0.3 起带 `mcpp.toml`；更早的版本（`WITHOUT_MANIFEST`）由 `install()` 写一份 `LEGACY_TOML`。
- `pkgs/m/marzer.tomlplusplus.lua`：Form B → Form A，`install()` 写 `mcpp.toml` 与模块单元，revision 注释 `1: Form B -> Form A`。

用在 `compat.openssl`：

- `mcpp = "*/mcpp.toml"`（Form A）。
- **3.5.9、3.5.1**：URL、sha256 都**不变**（上游 tarball）。`install()` 保留今天的 Configure + make 逻辑，另写一份与今天内联 `mcpp = {…}` **等价**的 `mcpp.toml`：anchor TU、`-l:libssl.a …` ldflags、`provides = {"platform-sdk"}` 都进这份 manifest。manifest 是逐版本的，所以 `platform-sdk` 只属于旧版本，新版本没有。行为零变化，`revision` 加一（recipe 变了，载荷没变）。
- **3.5.10、4.1.1**：URL / sha256 指向 fork 发布包，包内已有 `mcpp.toml`，`install()` 对它们直接 `return true`。
- 效果：一个身份；不换任何已发布字节；已发布的依赖者（`mcpplibs.mwrap.openssl@3.5.9`；grpc-m 的约束待 A4 确认）不坏；MySQL **不用改**；host 不用建。#1129 的功能需求（musl / 交叉、MSVC 链接参数、`strerror_r`）通过新版本交付——消费者迁到 3.5.10 才享受到。

四个方案对比：

| 方案 | 做法 | 不可变策略 | 已发布依赖者 | MySQL | 代价 |
|---|---|---|---|---|---|
| D3-a | 3.5.9 换字节（v2 原方案） | **违反**（imgui 是一次性例外，需要维护者批准） | 仍可解析，但已有锁文件的 sha 不匹配 | 要 host，或钩子读源码树 | 最简单 |
| D3-b | 退役 3.5.9：消费者全迁 3.5.10，3.5.9 记入 `tests/versions-not-installing.tsv` | 不违反 | **已发布的 `openssl-m@3.5.9`（它的 manifest 写 `compat.openssl = "3.5.9"`）解析失败；grpc-m 的约束我没读过（A4），同样可能受影响** | 要迁 | 破坏已发布包 |
| D3-c | 新身份（如 `mcpplibs.openssl`）并行，旧身份冻结 | 不违反 | 保持 | 不改 | 两个 OpenSSL 身份：解析器的"一图一份"保证不跨身份，混合图会有重复符号 |
| **D3-d（推荐）** | Form A + 旧版本由 `install()` 写 manifest | 不违反 | 保持 | **不改** | 描述符保留旧钩子直到退役；布局风险 R16；**未验证** |

**R16（布局）——已定：子目录方案（你已确认）。** 今天的钩子把 `include/` 与 `lib/` 装在 `pkginfo.install_dir()` 根下（`--prefix=<install_dir>`，`mcpp_openssl_anchor.c` 也在那里），MySQL 两个钩子读的就是这个根。Form A 的 `*/mcpp.toml` 要求 manifest 在**一层包裹目录**里，相对路径相对 manifest 解析。所以：

- 旧钩子（Linux / macOS 的 `_install_impl`、Windows 的 `_install_windows`）的 `prefix` 由 `pkginfo.install_dir()` 改为 `<install_dir>/openssl-<版本>/`；`mcpp.toml` 与 anchor TU 写在同一个目录里；`ldflags` 的 `-Llib` 与 `include_dirs = ["include"]` 的相对路径因此原样成立。这与 `pkgs/c/cmdline.lua` 把解包树移进 `prefix` 的做法一致。
- MySQL 两个钩子各改**一处**读取：`pkginfo.install_dir("compat:openssl", "3.5.9")` 之后拼上 `openssl-3.5.9`（`wellwei.libmysqlclient.lua` 第 56–57 行，`mysql-connector-cpp.lua` 第 204–205 行，含回退路径 `compat-x-openssl/3.5.9`）。它们对 OpenSSL 的全部使用就是把这个目录传给 CMake 的 `OPENSSL_ROOT_DIR` / `WITH_SSL`（F20），所以改动只有这一处。
- 这两处改动与旧钩子的 `prefix` 改动必须在**同一个 PR**（C1）里，否则 MySQL 会找不到 OpenSSL。MySQL 描述符因此各加一个 `revision`，注释写明"只改读取路径，载荷不变"。
- 仍要在 A1 / C1 里验证：三个 OS 上 `make install_sw` / `nmake install_sw` 装到子目录没有问题（`lib64` 的处理在今天的钩子里已有）、MySQL 两个成员全绿。

**回退：** A1 失败 → 退回 D3-a（需要维护者批准一次性例外，并要 host 或钩子读源码树，即 v2 的路线）或 D3-c。

### 11.4 同一身份内的 pin 阶梯（R15）

MySQL 精确 pin `3.5.9`（旧、物理）。某个消费者迁到精确 `3.5.10`（新、源码）后，**同时用到两者的图会被解析器拒绝**。缓解：

- 迁移时把消费者的 pin 写成范围（`^3.5.9` 一类；写法在 lint 与解析器里是否都接受，**S1 一并验证**）而不是换成另一个精确值。MySQL 在图里时，交集落在 3.5.9（图保持今天的样子）；MySQL 不在时，落在 3.5.10（源码构建）。迁移因此是平滑的，而且不需要 MySQL 先动。
- 反过来，MySQL 迁走（WS-M 的 M4）之后，3.5.9 成为没有内部消费者的旧条目，但按"已发布版本不移除"继续存在。

### 11.5 MySQL 轨道（WS-M，独立）

最合理的模型是：**能进构建图的库，做成"源码资产 + `mcpp.toml` + 生成配置快照"的 in-graph 包；依赖走图边；`install()` 只留给必须在宿主上跑的东西。** OpenSSL、libmysqlclient、Connector 同一个模型。

| 包 | in-graph 可行性 | 依据 / 未知 |
|---|---|---|
| libmysqlclient 8.4.6 | 高 | 抽出的源码只有 213 个 TU，5 个 CMake 文件，152 个配置探测，可固化成每平台 `my_config.h` 快照（Shape E）；有 #1075 之前的先例。**8.4.6 没有实测** |
| Connector/C++ 的 JDBC 部分 | 已在图里 | 23 个驱动源文件 |
| Connector/C++ 的 X DevAPI | 未知，较难 | 自带 protobuf 3.19.6（628 个文件）、zlib、zstd、lz4、rapidjson，用自带 protoc 从 81 个 `.proto` 生成代码；索引里是 protobuf 35.1、zlib 1.3.2、zstd 1.5.7、lz4 1.10.0，没有 rapidjson。生成代码与运行时版本能否匹配**未验证** |

这条轨道**不在 OpenSSL 的关键路径上**（D3-d 下 MySQL 保持 3.5.9 即可），也不阻塞任何 OpenSSL 任务。`wellwei.` 是个人命名空间，轨道里的改动要和描述符所有者协调（D10）。

### 11.6 host 的去留

- `compat.openssl-host`：**不建。** 它会成为永久身份（已发布版本不移除），而它服务的需求（MySQL 的安装期 CMake）要么不存在（D3-d），要么将被 M2–M4 消除。
- `host/CMakeLists.txt` 的生成：**移出阶段 1**（fork 工具少一项，CI 少一项）。F19 的原型数据保留。
- 若将来 MySQL 需要"新版 OpenSSL 的物理归档"：备选是 MySQL 钩子直接在 `compat:openssl@<新版>` 解包后的源码树里跑 CMake、装到钩子自己的目录，不新增身份。**这条未验证**（Form A 包的 `install_dir` 在别的包钩子里是否可读、是什么布局），也需要先恢复那项生成。

### 11.7 对 §9 的影响

| §9 的行 | v3 |
|---|---|
| `compat.openssl-host` + 两个 MySQL 改指向 | **取消**：MySQL 不改，host 不建；#1129 的这部分需求消失而不是被替换 |
| revision 递增（3.5.9、3.5.1 保留 URL 与 sha256） | **与 #1129 一致**：3.5.9 / 3.5.1 保留 URL 与 sha256，`revision` 加一；v2 的"换字节"撤回 |
| 其余行 | 不变 |

### 11.8 决定项的变化

- D3 → D3-d（待你确认，S1 为闸门）。
- D7 → 取消。
- **D9** MySQL 轨道的范围与时间：并入这次工作，还是只作为独立后续轨道？我倾向后者。
- **D10** `wellwei.libmysqlclient` 的所有者是谁、如何协调。

## 12. 实施拆分与任务依赖

规模只是粗估（S ≈ 半天内，M ≈ 数天，L ≈ 一周以上，不含等待评审与 CI 排队）；标 ⚠ 的任务会向外部写（建仓、推送、发布、发 PR / 评论），**每一项都要你明确授权**。

### 12.1 任务

**WS-A 前置核对（只在本机，不写外部）**

| ID | 任务 | 前置 | 验收 | 规模 |
|---|---|---|---|---|
| A1 | **S1 描述符形态原型**：本地把 `compat.openssl` 改成 Form A + 旧版本 `install()` 写 manifest；定下 R16 的布局；验证 `^3.5.9` 范围写法 | — | 本机能做的部分：lint、`mcpp xpkg parse`、站点构建、`tests/prepare_mwrap_indices.py` 的 view 渲染通过；3.5.9 解析出的 include 目录与链接参数同今天逐项相同。三 OS 的实装留给 C1 | M |
| A2 | 工具成品化（本地 git 仓库，沙箱里）：生成器（幂等、`unlink`、`SOURCE_DATE_EPOCH`，F3、F4、F7）、分发头、manifest 生成、musl 补丁提交、I1–I7 检查脚本 | — | 3.5.10 与 4.1.1 各生成一次；I1–I7 在本机通过 | L |
| A3 | I7 原型：in-graph 构建的符号集与上游 `./config no-asm` 的 `nm` 差异为空 | — | 3.5.10 / 4.1.1 差异为空，或差异逐项解释 | S |
| A4 | 读 `mcpplibs/grpc-m` 的 manifest，确认它对 `compat.openssl` 的约束（`pkgs/g/grpc.lua` 里关于"compat.openssl 没有 windows 条目"的注释已陈旧：main 上有；它的 manifest 约束我没读过） | — | 结论写进 §7 | S |
| A5 | autoupdate 对接：tag 模板 `v${version}-mcpp1`；docs/automatic-updates.md 要求"升级不改 recipe"，fork 发布与 xpkgindex-update 的先后 | — | 方案写进 §6.1 | S |
| A6 | 最低 mcpp 版本：`[target.*.runtime] libraries` 需要 2026.9.12.3+（`private_include_dirs` 旧引擎只警告并忽略，不致命）；CI 钉 2026.12.13.2 | — | manifest 的 `[package] mcpp = ">=…"` 定值 | S |
| E1 | feature × triple 小实验（R14）：只在启用 `asm` 且 x86_64 上编译 `.S` | — | 能直接写，或确定用"自带保护的空 TU" | S |

**WS-B `mcpplibs/openssl` 仓库**

| ID | 任务 | 前置 | 验收 | 规模 |
|---|---|---|---|---|
| B1 ⚠ | 建仓（D1、D8）：fork 或空仓库；默认分支 `mcpp`；删上游 workflows；分支保护；第二审核人 | A2、**G1** | 仓库存在；I1 的白名单生效 | S |
| B2 | CI：Linux（glibc / llvm / `x86_64-linux-musl` 运行 / `aarch64-linux-musl` 构建）、macOS、Windows（llvm 与 msvc 各一次）；I2 三 OS 再生成比对；I6；I7；测试程序（TLS 1.3 回环、已知答案） | B1 | §5.6 矩阵 | L |
| B3 | 分支 `mcpp/3.5.10`、`mcpp/4.1.1`，CI 绿。**Windows 是最长的杆**：R1，`cl.exe` 不缓存，Configure 要 Windows perl（F8） | B2 | 三 OS 全绿；Windows 单独记耗时 | L |
| B4 ⚠ | 发布工作流 + `-mcpp1` 发布包（sha256、I5 重建比对、构建来源证明） | B3 | 发布包可重建，sha256 一致 | M |
| B5 ⚠ | CN 镜像（`gitany mirror --plan`，先 `--dry-run`，再 `--verify --anonymous`） | B4、**G2** | 字节相同、sha256 相同、匿名可达 | S |

**WS-C 索引**

| ID | 任务 | 前置 | 验收 | 规模 |
|---|---|---|---|---|
| C0 ⚠ | P1b：修 `validate.yml` 的日志转储（找不到 `.mcpp/.xlings/data/xpkgs/...`） | — | 下次 `install()` 失败时 CI 能看到日志尾部 | S |
| C1 ⚠ | **P2a**：`compat.openssl` Form B → Form A（只改旧版本的形态，`revision` 加一，零行为变化）：旧钩子的 `prefix` 改为 `<install_dir>/openssl-<版本>/` 并写 `mcpp.toml`（R16）；**同一个 PR** 里 `wellwei.libmysqlclient`、`mysql-connector-cpp` 各改一处读取路径并加 `revision`。先作草稿 PR 让 CI 在三 OS 验证 | A1、**G3** | **不修改任何现有 `tests/examples/*/mcpp.toml` 与消费者描述符**，现有全部 OpenSSL 消费者成员与两个 MySQL 成员（含 JDBC）在三 OS 全绿；Windows 与今天一样；用户可见面不变（§14.0） | M |
| C2 ⚠ | **P2b**：加 3.5.10 / 4.1.1（先 linux + macOS）+ 新版本的测试成员（注意：根 `mcpp.toml` 的 `compat.openssl` override 会把工作区成员图强制到 3.5.9，3.5.10 / 4.1.1 的成员要做成工作区之外的独立项目，像 `every-listed-version` 那样，或调整 override 的范围——**S1 一并验证**）；docs（英文与 `docs/zh/`）；autoupdate 声明 | C1 已合入或合并成一个 PR、B4、B5、A5、A6 | `every-listed-version` 对三个版本通过；CN 链接可达；musl 图能链接 | M |
| C3 ⚠ | Windows 条目：为新版本加 `xpm.windows` | B3 的 Windows 全绿、C2 | 三个 Windows 分片全绿；不满足就保持新版本只覆盖 linux / macOS | S |
| C4 ⚠ | 消费者逐个迁移（范围写法，§11.4）；**curl / asio / httplib 等重 CPU 的先等 E 完成**，否则 AES-GCM 约慢 42 倍（F13） | C2；性能敏感者另需 E5 | 每个一个小 PR，成员全绿 | 每个 S |

**WS-D openssl-m**

| ID | 任务 | 前置 | 验收 | 规模 |
|---|---|---|---|---|
| D1 ⚠ | `release/3.5` 与 `main` 两条线；`tools/surface.py` 的头文件发现；测试按 `OPENSSL_VERSION_MAJOR` 条件化 | C2、A4 | `tests/mwrap/openssl-tls` 在 3.5.10 与 4.1.1 各一步 | M |
| D2 ⚠ | 发布 `mwrap-3.5.10`、`mwrap-4.1.1`；索引 `pkgs/mwrap/openssl.lua` 加两个 key；CI 显式写版本（§7 的陷阱） | D1 | 模板安装验收 | S |

**WS-E 汇编（P4）**

| ID | 任务 | 前置 | 验收 | 规模 |
|---|---|---|---|---|
| E2 | perlasm 产物生成（x86_64：elf / macosx / nasm；aarch64：linux64 / ios64 / win64） | A2、E1 | 每个（架构，OS）一份 | L |
| E3 | manifest 的 triple 块 + `asm` feature + 分发头的 `MCPP_OPENSSL_ASM` | E2 | 库与消费者看到同一份 `configuration.h`（F16、F17） | M |
| E4 | 三 OS 上 asm 与 no-asm 的已知答案一致 | E3、B2 | 门槛 | M |
| E5 | 默认开关决定（R13：feature 取并集，没有简单手段强制 portable） | E4 | 决定写进文档 | S |

**WS-M MySQL（独立，不阻塞上面任何一条）**

| ID | 任务 | 前置 | 验收 | 规模 |
|---|---|---|---|---|
| M1 | 低风险的规范化（表 11.1 的 #3、#7、#8），**用户可见面冻结**（§14.1）：#8 加一个检查（JDBC 版本头常量与版本一致）；#3 声明 `platform-sdk`（单独一个 PR，它是唯一会改变某类用户结果的一项，见 §14.1）；#7 在下一次升版时把补丁放进源码资产。**#2 不动**：在 M4 之前安装期的物理归档必须是旧版 3.5.9，两层精确 pin 都是正确的 | C1、D10 | 各一个小 PR，成员全绿 | M |
| M2 ⚠ | libmysqlclient in-graph（Shape E；`my_config.h` 快照；压缩库与 SSL 走图内 compat 包；去掉 `c++-abi` 分支与 `-l:` ldflags） | D10 | 三 OS 示例通过；**8.4.6 先在本机验证** | L |
| M3 | Connector X DevAPI 评估：protobuf 策略（私有 3.19.6 子包，还是用索引的 35.1 重新生成）、rapidjson、lz4 | M2 | 一份结论文档（可行 / 不可行 / 保持钩子） | M |
| M4 ⚠ | MySQL 迁到新 OpenSSL，3.5.9 成为无内部消费者的旧条目 | M2、M3、C2 | 解除 R15 的阶梯 | M |

### 12.2 依赖图

```
A1 ─────────────────────────────► C1(P2a) ──────────┐
A2 ──► B1⚠(G1) ──► B2 ──► B3 ──► B4⚠ ──► B5⚠(G2) ───┼──► C2(P2b) ──► C4 迁移(逐个)
A3 ──► (并入 B2 的 I7)                                │        │            ▲
A5 A6 ──────────────────────────────────────────────┘        │            │ 性能敏感者
C0（独立，随时）                                               ├──► D1 ──► D2 │ 等 E5
A4 ──────────────────────────────────► D1                    │
                                                              └──► C3(Windows) ◄── B3 Windows 绿
E1 ──► E2 ──► E3 ──► E4(需 B2) ──► E5 ─────────────────────────────────────┘
M1 ─ M2 ─ M3 ─ M4(需 C2)        （WS-M 独立，只有 M4 依赖 C2）
```

关键路径：**A2 → B1 → B2 → B3（Windows）→ B4 → B5 → C2**。其余几乎都能并行：A1、A3、A4、A5、A6、E1、C0、WS-M 现在就可以开始，且除了 C0 / C1 / M* 的 PR 以外不需要任何外部写。

### 12.3 闸门（需要你授权才会执行）

| 闸 | 动作 | 为什么要先于下一步 |
|---|---|---|
| G1 | 在 mcpplibs 建 `openssl` 仓库（D1、D8） | 之后所有 CI 与发布都依赖它；仓库可删可改名，代价低 |
| G2 | 推送 tag、发布 release、镜像到 mcpp-res | **从这里起不可逆**：tag 不移动，资产的 sha256 一旦写进索引就不再变化 |
| G3 | 向索引开 PR（C0、C1、C2 …） | 对外可见 |
| G4 | 在 #1129 上留言 / 关闭（D6） | 你说过先不回复；建议等 C2 开出来之后一起处理 |
| G5 | 向 `openssl/openssl` 上游提交 musl 补丁（可选） | 对外可见 |

不可逆顺序：**所有闸门前的验证（A*、B2、B3 的三 OS 全绿）完成之后才过 G2；G2 之后才合 C2。** 这样不会出现"索引里已有 sha256，但发布包还要改"。

### 12.4 回退点

| 失败点 | 回退 |
|---|---|
| A1（Form A + 旧版本写 manifest）不成立 | D3-a（维护者批准一次性例外）或 D3-c，回到 v2 的路线；这时才需要 host 或钩子读源码树 |
| B3 的 Windows 过不了 | 新版本只发 linux / macOS（C2 不含 `xpm.windows`），Windows 继续用 3.5.9；R1 单独追 |
| 符号集（I7）有差异 | 不发布；逐项解释，或修生成器 |
| 汇编（E*）迟迟不成 | 新版本以 `no-asm` 发布并**明确写在描述符与 README 里**；性能敏感的消费者不迁移 |

## 13. 多视角自审

对 v3 的计划做一轮自审，每个视角问"这个计划在这里会怎么坏"。**有改动的结论在 §11–§12 里已落实**，这里记录发现了什么。

| 视角 | 发现 | 处置 |
|---|---|---|
| **索引维护者（策略）** | v2 的"3.5.9 换字节"违反不可变策略；上一条回复的"3.5.9 不动 + 同描述符 Form A"因 `mcpp` 是包级字段做不到 | **已改**：D3-d（§11.2–§11.3），A1 为闸门，列出 D3-a/b/c 为回退 |
| **已发布依赖者** | D3-b（退役 3.5.9）会让已发布的 `openssl-m@3.5.9` 解析失败（grpc-m 是否也受影响待 A4） | 排除 D3-b |
| **消费者（pin）** | 同一身份内旧、新两种形态并存：MySQL 精确 `3.5.9` 与任何精确 `3.5.10` 的消费者同图会被拒绝（R15） | **已改**：迁移用范围写法（§11.4）；范围写法的合法性放进 A1 验证 |
| **布局** | Form A 要求 manifest 在一层包裹目录里，而今天的钩子把 `include/ lib/` 装在 `install_dir` 根，MySQL 钩子读那里（R16）。我先前写"MySQL 零改动"没有算这一项 | **已定**子目录方案（你确认）：MySQL 各改一处读取路径，与旧钩子的 prefix 改动同一个 PR（§11.3） |
| **工作区 override（新发现）** | 根 `mcpp.toml` 的 `[workspace.dependencies] compat.openssl = {version="3.5.9", override=true}` 把工作区成员图强制到 3.5.9：新版本的测试成员若是工作区成员，会被改写回 3.5.9，测不到新版本。另一面，它也让索引 CI 不受 R15 阶梯影响 | C2 里新版本的测试成员做成独立项目（或调整 override 范围），A1 验证；§11.4 写入 override 作为用户侧逃生口 |
| **3.5.1 的消费者（新发现，更正 §6.2）** | v2 写"3.5.1 没有消费者 pin"是错的：`yizhinailong.mcr` 0.1.5 / 0.3.0 pin 3.5.1 | 3.5.1 保留（D3-d 本来就不动它）；D3-b（退役）更不可取 |
| **宽松范围的用户（新发现）** | 一个不等于已发布 key 的裸版本（如 `"3.5"`）按 caret 解析，加了 3.5.10 之后会落到新的、`no-asm` 的版本；仓内所有消费者都写精确 `"3.5.9"`，但外部用户我看不到 | 记为 R17（§14.0）：接受并写进描述符注释与 README；E（汇编）做为 C2 之后的第一个后续项，缩短这个窗口 |
| **MySQL 优化的边界（新发现）** | 上一版把 #2（放宽 OpenSSL 精确 pin）列进低成本清理，不对：M4 之前安装期必须读旧版 3.5.9 的物理归档；#7（补丁进源码资产）会改 URL / sha256，对已发布版本违反不可变，只能随下一次升版做 | **已改** M1 与 §14.1 |
| **性能** | 新版本 no-asm，AES-GCM 约慢 42 倍（F13）；一旦把 curl / asio / httplib 迁到 3.5.10 就是性能回退 | **已改**：C4 里重 CPU 的消费者等 E5；阶段 1 因为没有任何消费者自动迁移，所以接受 no-asm（D2 由此更容易答） |
| **供应链 / 安全** | 重新打包一个 TLS 库；"不改上游文件"靠 I1 检查；我们**不跑上游的测试套件**，一个被漏掉的源文件或宏会让某个算法悄悄缺失（链接错误能抓到缺符号，抓不到被关掉的功能） | **已改**：新增 I7（导出符号集与上游官方构建一致），A3 先做原型；B4 加构建来源证明；保留 R4 的第二审核人。**仍是风险**：测试覆盖弱于上游，这一点要在 README 里写明 |
| **运维 / 响应速度** | 上游发布一个安全版本后，要走 fork 分支 → 生成 → CI → 发布 → 镜像 → 索引 PR → openssl-m；人工太多 | A5 对接 autoupdate（每日扫描 + 自动开 PR）；目标"一个工作日内出包"仍是**提议，未验证可行**（R5）；安全发布的预通知期可以提前备好分支，**未验证** |
| **CI 成本** | 每个版本在 `every-listed-version` 里被装一次（只测 linux）；旧版本照旧跑 `install()`，耗时不是新增（main 上 Windows 钩子的耗时我没有数据，约 6 分钟是 #1129 的 host 钩子）；新版本在 Windows 的 `cl.exe` 不缓存，约 1100 个 TU | 记录耗时（R2）；若 Windows 默认用 llvm 则影响小，需确认 |
| **Windows / macOS 正确性** | 这是**未验证的最大一块**：图内编译、`configuration.h` 的 Windows 变体、`[runtime] libraries` 的 MSVC 渲染 | 发布前必须过 B3；不过就缩小范围而不是硬发（§12.4 的回退）；C3 把 Windows 单独拆开，不拖累 linux / macOS |
| **mcpp 引擎语义** | `[target.*.runtime] libraries` 要 2026.9.12.3+（旧引擎忽略未知键，库会少链 `dl` / `pthread`）；feature × triple 未验证；`private_include_dirs` 旧引擎只警告 | A6 把最低版本写进 manifest；E1 先做实验 |
| **不可逆性** | 不可逆的点：tag、发布包的 sha256 写进索引、已发布版本不能移除。v2 的 `compat.openssl-host` 是又一个永久身份 | host 取消；§12.3 把不可逆的步骤排在所有验证之后 |
| **范围控制（YAGNI）** | v2 的阶段 1 里有 `host/CMakeLists.txt` 生成、3.5.9 重新打包、MySQL 接线——都是为一个可以避开的需求服务 | **已删**：host、重新打包、MySQL 接线都移出阶段 1 |
| **MySQL 所有者** | MySQL 的改动是别人的包（`wellwei.`）；把 MySQL 重构捆进 OpenSSL 的关键路径，会让 OpenSSL 被一件不由我们控制的事拖住 | WS-M 独立，只有 M4 依赖 C2；D10 要协调 |
| **文档 / 双语** | 索引的 `docs/` 有 `docs/zh/` 镜像；`descriptor-examples.md` 要加一行"Form A + 旧版本写 manifest"的例子 | C2 的 docs 项里写明英文与中文一起改 |
| **#1129 与作者** | 新方案把 #1129 的需求都覆盖了，但"覆盖"是以另一种形态；作者的工作要署名；你说先不回复 | G4 保持；新 PR 描述里署名致谢（§9） |

### 自审之后仍未验证的

- A1：Form A + 旧版本写 manifest 在 compat 命名空间下通过 lint / `mcpp xpkg` / 站点构建，且 3.5.9 行为逐项不变；R16 的布局；`^3.5.9` 范围写法。
- macOS 与 Windows 上图内编译（B3）。
- I7：符号集与上游一致。
- E1：feature × triple。
- 4.x 对 curl、ngtcp2、websocket 的编译，grpc-m 的约束（A4）。
- MySQL 的 M2 / M3：8.4.6 的 in-graph 构建、X DevAPI 的 protobuf 策略。
- 安全发布的响应时间（R5）。

### 待你确认

见 §14：每一项都有推荐方案与理由。

## 14. 决策与推荐

### 14.0 总原则：用户侧不变，改动只在索引侧

开发者在自己的项目里写的东西不应该因为这次工作而改变。可见面与保证方式：

| 用户可见面 | 保证 | 怎么验证 |
|---|---|---|
| 包身份：`compat.openssl`、`wellwei.libmysqlclient`、`compat.mysql-connector-cpp` | 不新增、不改名（所以不建 `-host`，不另立新身份） | 描述符 diff |
| 已发布版本的 key、URL、sha256：OpenSSL 3.5.9 / 3.5.1，MySQL 8.4.6 / 26.7.0 | 不可变策略；旧版本只加 `revision` | C1 的 diff 里这些 sha256 一个都不出现 |
| 依赖写法与名字：`compat.openssl = "3.5.9"`、`libmysqlclient = "8.4.6"`、`mysql-connector-cpp = "26.7.0"`；feature 名（asio 的 `ssl`、httplib 的 `tls`、ngtcp2 的 `openssl`、Connector 的 `jdbc`）；模块名；头文件路径 | 冻结 | **C1 的验收：不修改任何现有 `tests/examples/*/mcpp.toml` 与消费者描述符，全部成员三 OS 全绿** |
| 3.5.9 / 3.5.1 的构建结果（汇编、物理归档、`platform-sdk`） | 旧钩子的构建逻辑不动，只换 prefix 并多写一份 manifest | C1 对比解析出的 include 目录与链接参数 |
| 唯一的新变化，且是**选择加入**的 | 写 `3.5.10` 或 `4.1.1` 才拿到新行为 | — |

**R17（新，残余风险）：** 一个**不等于已发布 key** 的裸版本（如 `"3.5"`）按 caret 解析，加了 3.5.10 之后会落到新的、`no-asm` 的版本。仓内的消费者描述符都写精确的 `"3.5.9"`（`mcr` 自己的 manifest 写 3.5.1，由工作区 override 统一），所以仓内不受影响；外部用户我看不到。接受它：这是用户自己选的范围；在描述符注释与 fork README 里写明新版本先是 `no-asm`；汇编（WS-E）是 C2 之后的第一个后续项，缩短窗口。

### 14.1 MySQL 两个包：按规范优化，用户可见面冻结

**冻结（用户可见）：** 包身份、版本 key 与 sha256、依赖写法、feature 名 `jdbc`、模块与类型（如 `compat::mysql_connector_cpp::get_mysql_driver_instance()`、`sql::SQLString`）、头文件路径。
**可以改（索引内部）：** 钩子、补丁的位置、`revision`、描述符结构、测试成员、lint 与检查。

| 序 | 内容 | 用户可见？ | 时机 |
|---|---|---|---|
| 0 | R16 的两处读取路径（`ssl` → `<install_dir>/openssl-3.5.9`，含回退路径）+ 各加一个 `revision` | 否 | **C1，同一个 PR**（不随它走 MySQL 会找不到 OpenSSL） |
| 1 | #8：给"JDBC 版本头常量与版本一致""Connector 目标名称"加检查，取代文档里的人工约定 | 否 | M1 |
| 2 | #3：声明 `platform-sdk`（它们确实用宿主 `/usr/bin/cc` 与 vswhere 构建） | **仅对写了 `[build] platform-dependencies = "refuse"` 的用户可见**：从"在交叉 / 非 glibc 图里链接期才失败"变成"带原因的明确拒绝"（机制同 openssl 描述符里 `platform-sdk` 注释所述，MySQL 上我没有实测）；默认构建不变 | M1 的**单独**一个 PR，需要维护者确认 |
| 3 | #7：补丁进源码资产。#1091 已经让补丁失败时大声报错；长期归宿是资产 | 否，但换资产就是新 URL / sha256，**对已发布版本违反不可变** | 只能随下一次升版（8.4.x / 26.x） |
| 4 | M2：libmysqlclient in-graph。**沿用 D3-d 的范式**——Form A，旧版本由 `install()` 写 manifest，所以 8.4.6 的 URL 与 sha256 不变 | 链接形态变化（静态归档 → 图内源码）；`requires c++-abi` 取消，是放宽；名字与 feature 不变 | 先在本机验证 8.4.6 能在图里构建，再提 PR |
| 5 | M3：Connector 的 X DevAPI | 同上 | 先出评估（protobuf 策略、rapidjson、lz4），再定 |
| 6 | M4 / #2：迁到新 OpenSSL，放宽两层精确 pin | 用户图里的 OpenSSL 可更新 | 最后；**M4 之前两层精确 `3.5.9` 是正确的**：安装期读旧版的物理归档 |

### 14.2 待决项：推荐与理由

| 项 | 推荐 | 理由 | 另选的后果 |
|---|---|---|---|
| **D1** 仓库形态 | **A：GitHub fork**（`mcpplibs/openssl` fork 自 `openssl/openssl`，分支 `mcpp/<ver>`，标签 `v<ver>-mcpp<N>`） | ① 对一个 TLS 库，**增量可审计**：`git diff openssl-<ver> v<ver>-mcpp<N>` 就是我们加的全部（I1：除 `crypto/o_str.c` 外只允许新增文件）；② GitHub 上直接显示 forked from，来源可查；③ 与你最初的提议一致；④ 退路便宜：发布包两种形态完全相同，索引侧不关心，若头两次升级后维护成本偏高就退到叠加层 | B（叠加层）：仓库更小、升级只改版本与 sha256，但增量在 CI 里才产生，评审者看不到最终文件；fork 的代价是要删上游 workflows（I1 允许 `D`）并为每个新 tag 重做增量，这由 A2 的工具自动化。建 fork 要用 GitHub API（`gh repo fork`；`gitany` 没有 fork 子命令） |
| **D2** 阶段 1 接受 `no-asm` | **接受** | ① 阶段 1 **没有任何消费者被自动迁移**：3.5.9 仍是汇编，仓内消费者描述符全部精确 pin 3.5.9，工作区 override 也强制 3.5.9；② 选择加入的用户换来的是 #1129 想要的东西——musl / 交叉可用、Windows 不再需要 perl + VS、一份源码三个 OS；③ 汇编要 6 套（架构，OS）的 perlasm 产物、Windows 上的 NASM，且 feature × triple 还没验证（E1），阻塞它会推迟所有收益；④ 缓解：描述符注释与 README 明说；重 CPU 的消费者（curl / asio / httplib）等 E5 再迁；汇编是 C2 之后第一个后续项 | 先做汇编：C2 推迟一个 L 级工作量。永远不做：性能缺口永久（AES-256-GCM 约 42 倍，F13）。残余风险见 R17 |
| **D3** 3.5.9 / 3.5.1 | **D3-d**：Form A + `install()` 给旧版本写 manifest，字节与行为不变；闸门 A1 | ① 不违反不可变策略；② 已发布的依赖者不坏：`openssl-m@3.5.9`、`yizhinailong.mcr` 0.1.5 / 0.3.0（pin 3.5.1）、grpc-m（待 A4）；③ 一个身份；④ MySQL 只改一处读取路径；⑤ 仓里已有两个同类先例（`cmdline`、`marzer.tomlplusplus`）；⑥ R16 已定 | A1 失败时：D3-a（维护者批准一次性例外 + 要 host 或钩子读源码树）或 D3-c（新身份，混合图有重复符号）。D3-b（退役）会破坏已发布包，不考虑 |
| **D4** 4.x | **只显式选择；不发 4.0.x** | ① 3.5 是 LTS，保持默认线；② caret 不跨主版本，所以 `^3.5.9` 结构上永远不会选到 4.x，不需要任何额外机制；③ 4.x 有 API 破坏（ENGINE 移除、`const` 签名，F15），自动采用会弄坏消费者；④ 4.0.4 与 4.1.1 同日发布，4.1 更新，没有消费者要 4.0；以后要加是纯新增，不违反不可变；⑤ 4.x 的支持周期未核实（R8），所以在描述符里标注为非 LTS，4.2 时再评估 | 发 4.0.x：多一条线要维护，没有消费者 |
| **D5** openssl-m 分支 | **`main` 跟 4.1，`release/3.5` 跟 3.5**，时机在 C2 之后 | ① manifest 的 `version` 与 `compat.openssl` 依赖是静态的，一个 manifest 只能发一个版本；② 两条线的表面不同（`const` 变更、被移除与新增的 API），`surface.tsv`（25,677 行）与测试都是线内数据；③ 共用工具改在 `main`、回合到 `release/3.5`；④ 符合 mwrap 规范的 tag 序列 `mwrap-<ver>`、tag 不移动 | 单分支两个 manifest：表面与测试互相缠绕。注意 `--package mcpplibs.mwrap.openssl` 不带版本只测最新，要显式写版本（§7） |
| **D6** #1129 | **现在不留言；C2 的 PR 开出来之后留一条**（映射表 + 致谢 + 说明被取代），是否关闭由你 / 维护者定；不改作者的分支 | ① 你说过先不回复；② 现在留言是在承诺一个还没有的东西；③ PR 存在后，"作者的想法去了哪里"才有具体可看；④ 作者的分支 90% 以上会变，直接重写没有意义。**C0（修 CI 日志转储）是最该先开的 PR**：零依赖、本身有价值，还能让 #1129 的 Windows 根因第一次可见 | 现在留言：风险低，但没有可指的实物 |
| **D8** 谁执行建库 / 镜像 | **你执行 G1 与 G2（或明确给出账户并授权我）；我提供脚本**：每条命令先 `--dry-run`，执行后用 `gitany mirror --verify --anonymous` 校验 | ① 凭据在你的 gitany 账户库里，我这边没有；② 建组织仓库、推 tag、发布资产是对外与不可逆的步骤；③ 这样我能把每一步写成可复核的命令，你只需要执行与确认 | 授权我执行：更快，但要先明确账户与范围 |
| **D9** MySQL 轨道 | **纳入，但拆成独立的小 PR，用户可见面冻结**：C1 里带两处强制改动；M1 各一个小 PR；M2 / M3 先评估后定；M4 最后 | ① 你已确认 MySQL 按规范优化、用户侧不变；② OpenSSL 的 PR 已经是主要风险，MySQL 改动不要捆进去，方便 review 与回退；③ D3-d 的范式同样能用于 MySQL（旧版本不换 sha256）；④ 除 M4 外没有 OpenSSL 任务依赖 MySQL | 全部并进 C1：一个很大的 PR，任何一处失败都拖住 OpenSSL |
| **D10** `wellwei.libmysqlclient` 的协调 | **把 `wellwei` 当作包的所有者**：C1 的 PR 描述里点名说明两处强制改动；M1 的 PR 请他 review；M2 / M3 先以 issue 或提案的形式发出再动手 | #1075 是 `wellwei` 写的，#1091 的后续由 `SPeak` 提交，说明维护者已经改过它，所以两处强制改动不需要事先批准；但批量重构一个别人的包应该先打招呼。他是否仍在维护我没有查 | 不打招呼：更快，但 M2 这类大改动有被拒绝的风险 |
| **D11**（新）Windows 范围 | **与 linux / macOS 解耦**：C2 先发 linux + macOS，C3 在 fork 的 Windows CI 与索引 CI 都绿之后再加 `xpm.windows` | ① Windows 是未验证的最大一块（R1；F8：Configure 要 Windows perl；`cl.exe` 不缓存）；#1129 的失败就在这里；② `xpm` 是逐平台的表，这样拆不影响任何消费者（Windows 上它们继续用 3.5.9）；③ 在没有 Windows 条目时写 `3.5.10` 的用户会得到明确的 `E_NOT_FOUND`，不是静默错误 | Windows 一起发：整体被最慢的一块拖住 |

### 14.3 起步与顺序

不需要任何外部写、你说"开始"就能做：**A1**（描述符原型）、**A2**（工具）、**A3**（符号集对比）、**A4**（读 grpc-m）、**A5**、**A6**、**E1**。

PR 顺序（每个都是闸门 G3，要你授权）：

1. **C0**：修 CI 日志转储（零依赖）。
2. **C1**：P2a，Form B → Form A（旧版本不变）+ MySQL 两处读取路径；草稿 PR 让三 OS 的 CI 验证；A1 通过后开。
3. 〔G1、G2〕fork 仓库与发布（B1–B5）；可以与 1、2 并行，但发布要等 B3 的 linux / macOS 全绿。
4. **C2**：加 3.5.10 / 4.1.1（linux + macOS），新版本的测试成员做成工作区之外的独立项目。
5. **C3**：Windows 条目。
6. **D1 / D2**：openssl-m 两条线。
7. **M1**：MySQL 规范化的小 PR。
8. **E**：汇编；之后 **C4**：重 CPU 的消费者迁移（范围写法）。
9. **M2 / M3 / M4**：MySQL in-graph 与迁移。

开始前我需要你确认的最小集合：**D3（以 A1 为闸门）、D1、D2**；D8 在 G1 之前确认即可。

## 15. 实施记录（2026-12-22，按 §14 的推荐执行；用户的两条指示：每个仓库一个 PR、含 Windows 一起做、用临时 draft PR 的 CI 验证）

> 本节是事后记录，只写做了什么、验证了什么、与 §11–§14 不同的地方。数字都来自 CI 或本机实测，不是推算。

### 15.1 结果

| 仓库 | 内容 | 验证 |
|---|---|---|
| `mcpplibs/openssl`（fork） | PR #1 合入（squash，d468fc8）：`mcpp/tools/mcppossl.py`、`prepare.pl`、overlay、消费者测试、`build.yml`；分支 `mcpp/3.5.10`、`mcpp/4.1.1`（上游 tag + 一个提交），标签 `v3.5.10-mcpp1`、`v4.1.1-mcpp1`，GitHub release 带 `openssl-<v>-mcpp1.tar.gz` 与 `.sha256`；GitCode `mcpp-res/openssl` 标签 `3.5.10`、`4.1.1` 同名资产 | PR 的 22 项检查全绿：生成（unix / darwin / windows）、装配、测试 linux gcc / llvm / musl static / aarch64 musl、macOS llvm、Windows llvm，两个版本各一遍，加 tooling 检查；GitHub 与 GitCode 下载回来的 sha256 都等于描述符里的值 |
| `mcpplibs/mcpp-index` #1131 | `compat.openssl` 改为 Form A；3.5.9 / 3.5.1 的 URL、sha256 不变，`install()` 写旧 manifest 到 `openssl-<ver>/`；新增 3.5.10、4.1.1 两个条目；两个 MySQL 包只改读取 OpenSSL 的路径并升 revision；`openssl-versions` CI 任务；`tests/examples/openssl` 的成员测试不再写死 3.5；Windows 临时目录前缀缩短；`mcpplibs.mwrap.openssl` 4.1.1、3.5.10 条目；`tests/mwrap/openssl-tls` 不再写死版本；文档 | 已 squash 合入（`90c96b34`），合并前 46 项检查 42 成功、4 跳过、0 失败 |
| `mcpplibs/openssl-m` | `main` = 4.1.1（PR #2），`release/3.5` = 3.5.10（直接推分支，不单开 PR，遵守"每仓库一个 PR"） | PR #2 已合入（`2c6f6873`）；`mwrap-3.5.10`、`mwrap-4.1.1` 已发布，GitCode `mcpp-res/mwrap-openssl` 镜像的 sha256 与 GitHub 一致 |

### 15.2 与设计不同的地方

1. **fork 的默认分支是 `main`，不是 §3 里写的 `mcpp`。** 工具、工作流与 README 在 `main`，发布分支是 `mcpp/<ver>`。
2. **`deps` 是平台级的**（描述符的 `deps` 写在 `xpm.<platform>` 下，不分版本）：新旧版本共用 `xim:make`、`xim:perl`、`xim:glibc`、`xim:linux-headers`。对 3.5.10 / 4.1.1 它们是多余的依赖：openssl-m 的 CI 日志里装 4.1.1 时仍然下载了 `xim:perl`，不影响正确性，代价是多一次解析与下载。要去掉，要么拆身份，要么等描述符支持逐版本 deps。
3. **没有拆 PR，Windows 也在同一个 PR**（D11 改为用户的指示）。Windows 的实测结论见 15.3。
4. **openssl-m 的 `release/3.5` 直接推分支**，没有第二个 PR；CI 的触发条件加了 `release/**`，打 tag 前要求该提交上 `ci.yml` 成功（`release.yml` 的既有门禁）。
5. **候选索引的固定**（`MCPP_INDEX_CANDIDATE`）沿用 3.5.9 的先例：指向 #1131 的一个提交，合入后不撤（撤要再开一个 PR）。

### 15.3 实测中发现的问题（都已处理）

| 问题 | 原因 | 处理 |
|---|---|---|
| 4.1.1 `OPENSSLDIR` 未声明 | mcpp 会改写带引号的 `-D` 字符串 | 宏改到调度头 `configuration.h` 里，用 `MCPP_OPENSSL_BUILDING` 守卫 |
| Windows 与 unix 生成的头不同 | Windows perl 写出反斜杠路径、`bn_conf.h` 是平台变体 | 规范化正则；`bn_conf.h` 当作变体 |
| Windows 上 `tar` 把 `D:` 读成主机名 | GNU tar 的 `host:path` 语法 | 解包用相对路径 |
| Windows 索引任务路径超过 260 | 临时前缀过长，perl 的 `-d` 查找失败（`main` 上本来就有） | 前缀改短 |
| macOS 任务被取消，没有 runner | GitHub 的 macOS arm64 容量不足，排队约 20 分钟后被取消 | 反复 `rerun --failed`，第三次拿到 runner，通过 |
| `candidate (compat:openssl 4.1.1)` 失败 | `tests/examples/openssl/tests/tls.cpp` 写死了 3.5 | 改成与版本无关的检查（主版本 ≥ 3，库与头文件的版本号一致） |
| openssl-m `tls-loopback` 模板在 4.1.1 上编译不过 | `X509_get_subject_name` 返回 `const`；`SSL_set1_host` 在 4.0 弃用，`--strict` 报错 | 用 `X509_NAME_new` + `X509_set_subject_name`，加 subjectAltName，改用 `SSL_set1_dnsname` |
| openssl-m 的导出审计与 CI 不一致 | 本机的 `clang++` 垫片解析到 20.1.7，CI 是 23.1.3，`OPENSSL_NONSTRING` 的分类不同 | 用 23.1.3 重新推导；`check_exports.py` 在无 `.a` 时读构建的目标文件（`MWRAP_OPENSSL_OBJECTS`） |
| `llvm-nm` 垫片拒绝 1000+ 个参数 | 启动垫片的参数个数限制 | `tools/surface.py` 分批调用 |
| `openssl-versions` 任务只跑了 Windows | matrix 的 `include` 条目没有原始键可匹配，后者覆盖前者 | 增加 `platform` 键，共 6 项 |
| `candidate (mcpplibs.mwrap:openssl 4.1.1)` 失败 | `tests/mwrap/openssl-tls` 用了 3.x 的 `const` 写法并写死 3.5.9 | 改成两个版本线通用，本机 3.5.9 / 3.5.10 / 4.1.1 通过 |

### 15.4 仍然成立的风险

- 新版本是 `no-asm`：AES-256-GCM 约慢 40 倍，curl / asio / httplib 一类的重加密消费者暂不应迁移。
- 没有跑上游自己的测试套件，只有已知答案测试与 TLS 1.3 内存 BIO 回环。
- 上游 tarball 的 PGP 签名没有校验，只核对了 GitHub release 上的 sha256。
- 范围写得宽松的消费者（如 `"3.5"`）会落到 no-asm 的 3.5.10（R17）。
- #1129 描述的 musl / MSVC 安装期问题在 3.5.9、3.5.1 上**没有**修（旧版本行为不变），遇到的使用者要换 3.5.10。原生 MSVC `cl.exe` 没有测过；aarch64 musl 只做了交叉编译，没有运行。
- 4.x 不在 LTS 线上，是否继续跟进由 4.2 之后再评估。
