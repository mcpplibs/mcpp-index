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
| `member` | 使用它的测试成员 | 与包同名的那个 |
| `systems` | 为哪些系统制作 | `linux-x86_64 linux-aarch64 macos-aarch64 windows-x86_64` |
| `native` | 每个系统的库 | 是 |
| `images` | openkal 镜像,只在 Linux 上构建一次 | 是 |
| `toolchains` | 使用方的工具链 | 该腿范围允许的最旧者,以及本索引测试的最新者 |
| `revision` | 某版本已发布过、要重做时的序号 `N` | 无 |
| `mcpp_version` | 一个发布版,或候选 `run:<编号>` | 固定版本 |
| `publish` | 把归档上传到 `xlings-res` | 否 |

各系统在本机打包自己的库,再与镜像合并,使一个系统与架构的归档同时含二者。随后该包自己的测试成员带 `try-prebuilt`
用每个归档构建并运行,构建没有取用该包即失败。产出为:归档、`mcpp emit xpkg --package` 写给 xim-pkgindex 的条目、
本索引那一行的补丁,以及一份摘要。

提交步骤:

1. 带 `publish` 运行:归档发到 `xlings-res/<名字>`(GitHub 与 GitCode),每个附 `.sha256`,一个版本一个 release;
   已发布的资产只比较、不替换。
2. 向 `openxlings/xim-pkgindex` 提交带该条目的 PR。
3. 合并后,在本仓库(镜像来的包在 mwrap)提交带该行的 PR。CI 在各系统上向 mcpp 请求该包。

有依赖的包按依赖图的次序在依赖之后制作(`grpc.grpc`:先 abseil、c-ares、re2、openssl 与 protobuf),且它们的行已就位。
条目的 `deps` 列出版本条目指明了预构建包的依赖;其余依赖由运行逐一写出,不用 mcpp 的构建需自行提供它们。

## 依赖版本变化时

包记录了制作时各依赖的版本。若本次构建中一个编译 C++ 的依赖版本不同,或一个只编译 C 的依赖版本更旧,就不取该包,
从源码构建(构建输出写明是哪一个)。本索引中这类依赖的版本改变后,重做依赖它的包:以下一个序号作 `revision` 运行
工作流并发布,在 xim-pkgindex 该版本的条目中加 `revision = <N>`。本索引的那一行不变。

已发布版本的源码归档或描述符的 feature 改变时同样重做:记录里写着源的摘要与 feature。

## 撤回一个包

删掉那一行。写了 `try-prebuilt` 的项目随即从源码构建。xim 条目与归档保留:已发布的资产从不替换或删除,缓存了旧索引的
客户端仍持有它的摘要。有缺陷的包以新的修订版修复,而不是改资产。
