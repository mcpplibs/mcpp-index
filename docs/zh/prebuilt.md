# 预构建包

[English](../prebuilt.md) | **简体中文**

本索引某个包的某个版本可以指明一个**预构建包**:同一个库,已经编译好,发布在 xim 索引里。

```lua
["1.4"] = {
    url    = { ... },
    sha256 = "...",
    mcpp_prebuilt = "xim:zlib-dev@1.4",
},
```

引用写 xim 包的全名。带自己 namespace 的包写上它(`mcpp_prebuilt = "acme:zlib-dev@1.4"`),不要写
`xim:acme:zlib-dev`([分发规范](specs/distribution-policy.md))。

只有二进制的库没有可退回的源码:写成绑定包([包形态 J](package-types.md#j-绑定-xim-的二进制compatpdfium--compatslint))。

在依赖上写 `try-prebuilt = true`(mcpp SPEC-004 §21)的项目,在预构建的库可以服务本次构建时链接它,否则从源码编译,
构建输出写出原因。不写该键的项目、以及不认识这个键的 mcpp,一如以往从源码构建。决定取舍的规则在引擎里
(mcpp SPEC-014 §4.11),本索引不另写一份。使用这一行需要 mcpp 2026.12.26.1 或更新;本索引的 mcpp 下限不因此提高。

从 `mcpplibs/mwrap` 镜像来的包(`pkgs/mwrap-compat/`),这一行在 mwrap 的 `mcpp/index/pkgs/compat/` 中写,
由 `tools/compat_index.py sync` 带到这里。

## 一行需要满足什么

CI 对改动到的描述符的每一行检查,每周检查全部行(`prebuilt` 作业,`tools/ci/check_prebuilt.py`):

- 对条目写有该行的每个系统,xim 索引都有所指的版本;
- 在 Linux x86_64 与 aarch64、macOS、Windows 上,写 `try-prebuilt` 的项目确实拿到该包:mcpp 按摘要取归档,核对包自己的
  记录(`[distribution]`:源与源的摘要、feature、依赖),挑出一条腿,并由 `mcpp why features` 报告。不编译任何东西。

xim 索引还没有所指版本的行会被拒绝,并写出制作与提交该包的命令。

## 制作、试用与提交

手动启动工作流 `.github/workflows/prebuilt.yml`:

```bash
gh workflow run prebuilt.yml -R mcpplibs/mcpp-index -f package=compat.zlib@1.4
```

| 输入 | 含义 | 不给时 |
|---|---|---|
| `package` | 本索引的 `<命名空间>.<名字>@<版本>` | 必给 |
| `as` | 它在 xim 索引中的名字 | 库名;被别的包占用时加 `-dev` |
| `features` | 制作时在缺省之外启用的 feature,即依赖它的包所要求的:`upb` | 无 |
| `member` | 使用它的测试成员 | 与包同名的那个,否则是不要求所缺 feature 的第一个 |
| `systems` | 为哪些系统制作 | `linux-x86_64 linux-aarch64 macos-aarch64 windows-x86_64 windows-aarch64` |
| `native` | 每个系统的库 | 是 |
| `images` | openkal 镜像,只在 Linux 上构建一次 | 是 |
| `made_with` | 制作库所用的工具链,用于模块只能由较新者编译的库:`linux-x86_64=gcc@16.1.0,llvm@20.1.7`,每个所指的系统一个词 | 每种 C++ 标准库的最低版本;C 的库只用第一个 |
| `toolchains` | 使用方的工具链,写法相同 | 每种 C++ 标准库中,某条腿允许的最旧者与最新者 |
| `xim_ref` | 本次运行读取的 `openxlings/xim-pkgindex` 分支,用于依赖的条目尚在 PR 中的情形 | 主分支 |
| `revision` | 某版本已发布过、要重做时的序号 `N` | 无 |
| `mcpp_version` | 一个发布版,或候选 `run:<编号>` | 固定版本 |
| `publish` | 把归档上传到 `xlings-res` | 否 |

运行按启动它的分支中的描述符制作该包,使用自己的 mcpp home,其索引即该分支与 xim 索引。各系统在本机打包自己的库,再与
镜像合并,使一个系统与架构的归档同时含二者。一条腿供制作它的 C++ 标准库及其后续版本使用,因此每种标准库以最低的工具链
制作。随后该包自己的测试成员带 `try-prebuilt` 用每个归档构建并运行,构建没有取用该包即失败:mcpp 按该包将来的条目取得
它,条目加在本次运行所用的那份 xim 索引中。产出为:归档、`mcpp emit xpkg --package` 写给 xim-pkgindex 的条目、本索引
那一行的补丁,以及一份摘要。

提交步骤:

1. 带 `publish` 运行:归档发到 `xlings-res/<名字>`(GitHub 与 GitCode),每个附 `.sha256`,一个版本一个 release;
   已发布的资产只比较、不替换。新名字的仓库先由 xim-pkgindex 的 `mirror-provision` 工作流建立,只有它能建仓。
2. 向 `openxlings/xim-pkgindex` 提交带该条目的 PR。
3. 合并后,在本仓库(镜像来的包在 mwrap)提交带该行的 PR。CI 在各系统上向 mcpp 请求该包。

有依赖的包按依赖图的次序在依赖之后制作(`grpc.grpc`:先 abseil、c-ares、re2、openssl 与带 `upb` 的 protobuf):所用分支中
它们的行已就位,条目合并之前以 `xim_ref` 指明其所在分支,因此两个索引各用一个 PR 即可容纳整张图。条目的 `deps` 列出
版本条目指明了预构建包的依赖;其余依赖由运行逐一写出,不用 mcpp 的构建需自行提供它们。

## 各系统以什么工具链制作

一条腿供制作它的版本及以后的版本使用,不供更早的版本使用(每种范围及其由来见 mcpp 的
[第 12 章](https://github.com/mcpp-community/mcpp/blob/main/docs/zh/12-binary-distribution.md))。因此本索引的包以可用的最低
版本制作:

| 系统 | 制作所用 | 能够取用的构建 |
|---|---|---|
| Linux x86_64 | GCC 15.1.0;LLVM 20.1.7 | libstdc++ 15 或 libc++ 20,及以后 |
| Linux aarch64 | LLVM 23.1.3 | libc++ 23 及以后 |
| macOS arm64 | LLVM 20.1.7 | libc++ 20 及以后,macOS 14.0 及以后 |
| Windows x86_64 | 基于 Visual Studio 2022 的 Clang 23.1.3 | MSVC 工具集 14.44 及以后,`/MD` |
| Windows arm64 | Visual Studio 2026,`cl.exe` 19.52 | `cl.exe` 19.52 及以后,`/MD` |

这些版本写在 `tools/ci/try_prebuilt.py` 的 `MADE_WITH`,`made_with` 为单个包另行指定。C 的库不要求 C++ 标准库,一份即可供
各种标准库使用。

- **模块只能由较新编译器编译的库**写明该编译器。`grpc.grpc` 与 `opencv.opencv` 的接口暴露所包装头文件中内部链接的名称,
  GCC 15 拒绝;它们的 libstdc++ 腿以 GCC 16.1.0 制作,要求 libstdc++ 16。
- **glibc** 由库决定:多数为 2.38,sqlite3 与 SQLiteCpp 为 2.34,zlib 不高于 2.17。2.38 来自索引的工具链编译时所用 glibc 的
  头文件;这些工具链的 libstdc++ 自身也要求 2.38,libc++ 要求 2.34。
  工作流的 `sysroot` 可指定较早的一份 `xim:glibc@2.34`,用于以 LLVM 制作的 C 库与使用 libc++ 的 C++ 库。
- **Linux aarch64** 没有 GCC 腿:mcpp 在该系统上的 GCC 是 musl 的。**Windows arm64** 以 `cl.exe` 制作,即 mcpp 在该系统
  上缺省使用的编译器。`compat.ffmpeg` 与 `opencv.opencv` 以 Clang 制作:它能汇编两者的 NEON 代码,`cl.exe` 不能,而 ABI
  相同。在该系统上以 Clang 构建且导入 `std` 的程序需要 mcpp 2026.12.27.1 或更高版本。

本索引以外的包采用相同的版本,工程便能以一套工具链取用两者。采用其他版本不被拒绝:包陈述自己由什么制作,mcpp 据此判断。

## 接口需要另行说明的内容

镜像经一个接口供 Linux、macOS 与 Windows 的程序使用,接口由 `mcpp pack` 从库的头文件或模块生成(mcpp SPEC-014 §6.1)。
模块库无需说明。C 库的头文件没有写明的内容,写在描述符中读取它的平台的块里(`compat.sqlite3`):

```lua
openkal = {
    metadata = { interface = {
        headers = { "sqlite3.h" },          -- 程序所包含的头文件
        words   = { sqlite3_config = 3 },   -- 可变参数函数在固定参数之后的字数
        absent  = { "sqlite3_win32_*" },    -- 头文件中声明、本构建不定义的名称
    } },
},
```

以 openkal 为目标的构建读取 `openkal` 块,不再读取 `linux` 块。`linux` 块为该构建给出内容的描述符,在新的块中重复它;
`mcpp xpkg parse` 指出被略去的键。

## 依赖版本变化时

包记录了制作时各依赖的版本。若本次构建中一个编译 C++ 的依赖版本不同,或一个只编译 C 的依赖版本更旧,就不取该包,
从源码构建(构建输出写明是哪一个)。本索引中这类依赖的版本改变后,重做依赖它的包:以下一个序号作 `revision` 运行
工作流并发布,在 xim-pkgindex 该版本的条目中加 `revision = <N>`。本索引的那一行不变。

已发布版本的源码归档或描述符的 feature 改变时同样重做:记录里写着源的摘要与 feature。

## 撤回一个包

删掉那一行。写了 `try-prebuilt` 的项目随即从源码构建。xim 条目与归档保留:已发布的资产从不替换或删除,缓存了旧索引的
客户端仍持有它的摘要。有缺陷的包以新的修订版修复,而不是改资产。
