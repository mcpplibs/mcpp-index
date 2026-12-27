# 二进制分发与 PR 流程:mcpp-index / xim-pkgindex 联合规范(讨论稿)

状态:讨论稿,未提交。日期 2026-12-28(第八版)。
已合入的包不撤回,做迁移。重点交付是文档、规范和 skill;CI 与 bot 是配套。

## 0. 核心点

1. 二进制放 xim-pkgindex;mcpp-index 只放源码(或胶水代码)和对 xim 的引用。不改 mcpp 引擎。
2. xim 社区和第三方的新包带前缀,前缀 = 二进制的产出者;官方维护的可以不加,默认就是 `xim`。
   mcpp-index 的包必须有 namespace。
3. 裸名重名时,无前缀或 `xim` 的包优先,不新增字段。引用仍然写全。
4. mcpp-index 可以用 hook:PR 写理由,逻辑简单。xim-pkgindex 不另加限制。
5. 先在自己 fork 里开 PR 跑通 CI,再向主仓库提 PR,简介带 fork PR、运行链接和状态。维护者和 bot 豁免。
6. mcpp-index 的 `main` 开分支保护,必过一个汇总检查 `required`。
7. xim 存量包现在不迁移;以后第一批是 7 个上游少于 100 star 的第三方包。
8. mcpp-index 里的预构建包**全部**迁到 xim,按本规范改为引用,不撤回。全量扫描确认是 8 个。
9. 重点是规范、文档和 skill;CI、bot、分支保护是配套。

## 1. 模型

| 情况 | mcpp-index 里放什么 | 引用写法 | 消费者 |
|---|---|---|---|
| 能从源码构建 | 源码描述符 | 版本项加 `mcpp_prebuilt`(可选加速) | 想用预构建时写 `try-prebuilt` |
| 只有二进制 | 许可文件、锚点源、链接声明 | 按版本的 `deps` + 绑定 `install()` | 无感 |

xim 载荷保持上游目录布局,可直接当运行时从 xlings 使用。

## 2. 通用规则(两个仓库的文档、规范、skill 都写)

### 2.1 二进制归属
可执行文件、动态库、静态库、导入库只经 xim 分发。写明来源、产出者、再分发许可和 sha256。
`url` 直接指向上游官方归档时不发生再分发;放到镜像上则许可必须允许。

### 2.2 namespace
- xim-pkgindex:社区和第三方的新包带 `namespace`,小写,发布后不改。前缀 = 二进制的产出者:上游官方原样
  发布用上游所有者(`gale-labs:gale`),重打包或自行构建用打包者。
- xim-pkgindex:官方维护的包(xim 索引自身、mcpp、mcpplibs)可以不加,默认就是 `xim`。
  本仓库 workflow 构建的预构建库属于这类,命名不变(`xim:zlib-dev`)。
- 官方所有者名单可配置:`xim-pkgindex/.github/official-owners.txt`,一行一个,不区分大小写,按包的
  `repo` 所有者匹配。初始内容:`openxlings`、`d2learn`、`Sunrisepeak`、`mcpplibs`、`mcpp-community`、
  `openkal-org`、`luban-os`、`meng-engine`。
- 名单只用来免掉 lint 提醒和划分迁移范围。上游不在名单里、但配方由官方维护的包,由审查认定。
- mcpp-index:每个包必须有 namespace(现有 659 个全都有)。

### 2.3 绑定包不能和它引用的 xim 包同名
mcpp-index 的 `a.b` 不能引用 xim 的 `a:b`:(namespace, name) 相同,按名字查找时分不开。
只在 mcpp-index CI 查这一条。

其他同名(两个无关的包)不设规则。两个 index 的包本来就分开存放(mcpp 自己索引的在
`<MCPP_HOME>/xpkgs`,xim 的在 `<MCPP_HOME>/registry/data/xpkgs`);但 mcpp 按 `{namespace}-x-{name}`
查找时会遍历所有存储根,现在其他同名仍可能出错,由 mcpp 的修复解决(尚未发布)。

### 2.4 引用与重名
- 引用一律写全。适用于 mcpp-index 的 `deps` / `mcpp_prebuilt`,也适用于 xim 配方的依赖
  (已有 `check-dep-namespace`)。
- 裸名有多家时,无前缀或 `xim` 的那个优先;不新增字段。只有前缀包之间重名时仍报歧义。
- xlings 代码还没有实现优先规则(`main` 的 `namespace_rank_` 只把 `local` 排后,#815 也没改)。
  [xlings#816](https://github.com/openxlings/xlings/issues/816) 里写的"默认标识"方案已被本结论取代。

### 2.5 PR 流程:先在 fork 的 PR 上跑通

fork 的 `main` 不用动。

```bash
# 一次性:fork 后在 Actions 页启用工作流(fork 默认关闭)
git fetch upstream main
git switch -c <branch> upstream/main                # 改动、提交
git push origin upstream/main:refs/heads/ci-base    # fork 上的对比基线
git push -u origin <branch>
gh pr create --repo <you>/<index> --base ci-base --head <branch>
# 全部通过后,用同一分支向主仓库开 PR
gh pr create --repo <upstream>/<index> --base main --head <you>:<branch>
```

- 两个仓库的 PR 工作流都不限目标分支,对比基线取 PR 的 base;发布、部署类只认 `main` 的推送,
  不会在 fork 里触发。
- 通过 = `required` 成功,其他任务成功或跳过;与本改动无关的基础设施故障,列链接和原因。
- 之后推送会同时更新两个 PR,简介里的链接和 SHA 跟着改;rebase 到新的 `main` 时 `ci-base` 重推。
- 主仓库 PR 合入后关掉 fork PR。
- 豁免:自动更新 bot;分支直接在主仓库的维护者。没有触发任何任务的改动写 `N/A`。
- fork 有自己的缓存,首次运行是冷启动。
- 主仓库的 bot 按 head SHA 读 fork 的检查结果,不依赖简介文字(公开 API,未实测)。

### 2.6 PR 简介与发布前清理

```markdown
## 改了什么
## 类型:源码包 / 引用 xim 的二进制包 / xim 二进制包 / 修复 / 文档
## Fork CI
- fork PR:
- 运行链接:
- head SHA:
- 结果:
## hook 理由(mcpp-index:新增或改动了 install() 时必填)
## 来源、产出者与许可(涉及二进制时必填)
## 没有验证什么
Authorship: ai-and-human | by-human
```

发布前清掉本机路径、用户名、邮箱和令牌。

## 3. mcpp-index 专有

每个包必须有 namespace,`tests/lint` 里现在没有对应检查,随 §3.4 补一条。

### 3.1 下载内容
包要链接、部署或运行的二进制只能来自 xim,不能来自下载的归档、`install()` 或构建脚本自行下载。
归档里用不到的二进制(测试数据、示例、工具目录)登记在例外清单(§3.4)。

### 3.2 两种引用
- 能从源码构建:保留源码描述符,版本项加 `mcpp_prebuilt = "<前缀>:<名>@<版本>"`;消费者写
  `try-prebuilt` 才用,取不到回退源码。需要 mcpp ≥ 2026.12.26.1。
- 只有二进制:按版本的 `deps` + 绑定 `install()`(参照 `compat.slint`、`compat.cudart`)。Windows 上绑定靠复制。

### 3.3 hook
- 可以用;PR 简介写理由:做什么,为什么描述符的键做不到。
- 逻辑简单:接线(链接或复制 xim 载荷的目录)、少量目录调整、生成头文件、小的源码补丁。
- 原则上不做:下载、跑构建系统、改厂商二进制(放 xim 侧)。
- bot 只查简介里有没有写,理由是否成立由审查判断。只看新增和改动的描述符,存量不追溯
  (`main` 上带 `install()` 的有 60 个)。

### 3.4 CI 与 bot
- 汇总任务 `required`(照 xim-pkgindex):`needs` 列出 `validate.yml` 的 PR 任务,`if: always()`,
  任一失败或取消即失败,跳过算通过。
- 二进制检查:按文件头识别(ELF / PE / Mach-O / `ar`),只扫改动到的描述符。例外清单
  `tools/ci/binary-exceptions.txt`(包、目录、原因)分两段:**待迁移**(只减不增,清空即迁移完成)和
  **未使用**。清单外出现二进制即失败;登记"未使用"要写原因,由审查判断。
- 评论 bot:PR 里的只读任务产出结果,`workflow_run` 任务发一条评论并原地更新。内容:二进制检查、hook 理由、
  fork CI 状态。不 @ 人,不检出 PR 代码。
- `check_prebuilt.py` 目前只认 `xim:<名>`,要接受带前缀的引用。本仓库的预构建 workflow 不用改。

### 3.5 分支保护(`main`)

设置:必过检查只有 `required`;禁止强推和删除分支;管理员可绕过。
不要求评审人数,不要求"合并前与 `main` 同步"(xim-pkgindex 两项都开了,这里 CI 时间长、维护者少)。

启用前提:
1. `validate.yml` 的 `pull_request` 去掉路径过滤。否则只改文档的 PR 拿不到 `required`,一直卡住。
   同时要保证这类 PR 不跑重任务。
2. `refresh-site-cache.yml` 现在直接 `git push` 到 `main`,改成开 PR。
3. 确认 bot PR 能拿到 `required`。最近两个(#1189、#1214)的运行一个任务都没跑出来,原因未查。
4. `required` 合入 `main` 之后再启用;之前开的 PR 要再推一次才有这个检查。

其他工作流(`site-check`、`openkal-*`、`xpkgindex-update`)带各自的路径过滤,不设为必过。
排不到 macOS 机器时由管理员绕过合入。

## 4. xim-pkgindex 专有
- lint:新增文件缺 `namespace` 时只提醒(是否官方维护由审查判断)。
- 文件名保持 `pkgs/<首字母>/<name>.lua`,有前缀的现有包就是这样放的。
- 载荷保持上游目录布局,导出库目录。
- hook:不另加限制,按现有 `xpkg-creater` 规范。
- 分支保护已有(必过 `required`、2 个评审),不改。

## 5. 规范、文档、skill 与配套

### 5.1 规则清单(规范正文按这个编号写,CI 和 skill 引用编号)

| 编号 | 规则 | 谁来查 |
|---|---|---|
| G1 | 二进制只经 xim 分发 | mcpp-index CI;xim 审查 |
| G2 | 涉及二进制写明来源、产出者、再分发许可、sha256 | PR 简介(bot);审查 |
| G3 | 绑定包不和它引用的 xim 包同 (namespace, name) | mcpp-index CI |
| G4 | 引用写全 `<前缀>:<名>@<版本>` | mcpp-index CI;xim `check-dep-namespace` |
| G5 | 裸名重名时无前缀或 `xim` 优先 | xlings 行为(待实现) |
| G6 | 先在 fork 的 PR 上跑通,主仓库 PR 简介带链接和状态 | bot 提醒 |
| G7 | 发布内容不带本机路径、邮箱、令牌 | 审查 |
| M1 | 每个包必须有 namespace | CI |
| M2 | 包要链接、部署或运行的二进制只来自 xim | CI + 例外清单 |
| M3 | 能源码构建:源码描述符,可选 `mcpp_prebuilt`;只有二进制:按版本 `deps` + 绑定 | 审查 |
| M4 | `install()` 只做接线和少量整理,PR 写理由 | bot 查有无;审查 |
| M5 | `main` 必过 `required` | 分支保护 |
| X1 | 社区和第三方新包带 `namespace`,官方可省 | lint 提醒 |
| X2 | 载荷保持上游目录布局,导出库目录 | 审查 |
| X3 | 文件名 `pkgs/<首字母>/<name>.lua` | 现有 lint |

### 5.2 核心交付:规范、文档、skill

| 仓库 | 类型 | 文件 | 内容 |
|---|---|---|---|
| mcpp-index | 规范(新) | `docs/specs/distribution-policy.md` + 中文 | G、M 规则正文 |
| | 文档 | `docs/prebuilt.md`、`docs/package-types.md` + 中文 | 引用写法、绑定包形态、例子 |
| | skill | `.agents/skills/add-mcpp-index-package` | 先判断源码还是二进制;绑定包验收 |
| | skill(新) | `.agents/skills/pr-workflow` | §2.5、§2.6 |
| | 模板 | PR 模板、`CONTRIBUTING.md` | 入口 |
| xim-pkgindex | 规范(新) | `docs/specs/distribution-policy.md` | G、X 规则正文 |
| | 文档 | `docs/00`、`docs/10` + 中文 | namespace、官方名单 |
| | skill | `.agents/skills/xpkg-creater`、`pr-workflow` | namespace;fork 先行 |
| | 模板 | PR 模板 | Fork CI 一节 |
| mwrap | skill | `mwrap-new-wrapper` | compat 包遵守 G1、M2、M3 |

### 5.3 配套与顺序
1. 规范、文档、skill、模板(两个仓库)。
2. mcpp-index 的 `required`、二进制检查、评论 bot(§3.4),然后开分支保护(§3.5)。
3. xim-pkgindex 的 lint 和 `official-owners.txt`。
4. 迁移(§6)。

## 6. 迁移

两件互不依赖的事。

### 6.1 mcpp-index 预构建包全部迁到 xim
全量扫描确认 8 个:

| 包 | 带二进制的平台 | 版本数 | 现在的来源 | xim 载荷 |
|---|---|---|---|---|
| `compat.pdfium`(试点) | 全部 | 1 | `bblanchon/pdfium-binaries` | 新增 `xim:pdfium` |
| `compat.onnxruntime` | 全部 | 1 | 微软官方发布 | 新增 `xim:onnxruntime` |
| `compat.paddle-inference` | Linux | 1 | 百度官方 | 新增 `xim:paddle-inference` |
| `compat.openvino` | Linux、Windows | 1 | Intel 官方 | 新增 `xim:openvino` |
| `compat.vulkan` | 仅 Windows(导入库、dll) | 4 | `xlings-res/vulkan-import` | 现有 `xim:vulkan-loader@1.4.357` |
| `mwrap-compat.accesskit` | 全部 | 1 | `AccessKit/accesskit-c` | 新增 `xim:accesskit` |
| `mwrap-compat.openblas` | 仅 Windows | 1 | OpenBLAS 官方发布 | 新增 `xim:openblas` |
| `weiwei201906.lume` | Linux、Windows | 6 | 源码包内 `thirdparty/_install*`,13 个静态库 | 新增 `weiwei201906:lume-thirdparty`(名称待定) |

顺序按表从上到下。

做法:
- 前 7 个:xim 加载荷(官方维护,不加前缀,写明二进制产出者和许可),mcpp-index 同名同版本改成绑定包
  (每个版本加 `revision`)。其他平台本来从源码构建的部分不动。`accesskit`、`openblas` 在 mwrap 改后同步。
- `lume`:构建脚本在上游源码里,只有环境变量 `LUME_INSTALL_DIR` 能换掉自带的库,索引侧改不了。
  需要作者改 `build.mcpp` 从 xim 取,发新版本;已发布的 6 个版本改不了,留在待迁移清单。

每个包的验收:现有成员测试不改即通过;`mcpp pack` 后移走存储仍可运行。

带二进制但没有用到、只登记例外的 22 个:`yara`、`polyclipping`、`sdl3-image`、`sdl3-mixer`、`mimalloc`、
`sweetline`、`basis_universal`、`huxerui.huxerui`、`imgui`、`openmp`、`openkal-musl`(8 字节空占位)、
`vulkan-memory-allocator`、`lvgl`、`libelf`、`stb`、`tinyobjloader`、`boringssl`、`raylib`、`libsystemd`、
`taskflow`、`libwebsockets`、`libintl`。
(`sweetline`、`huxerui`、`openkal-musl` 读过构建文件;内联描述符按源码清单判断;其余按所在的测试、示例、
工具目录判断,没有逐个构建验证。)

### 6.2 xim 存量包加前缀(现在不做)
范围:上游 GitHub 仓库少于 100 star 的包。xim 共 1047 个包:789 个 ≥100,176 个没有 GitHub 仓库地址
(量不了,不动),82 个 <100。82 个里:

| 类别 | 数量 | 处理 |
|---|---|---|
| `repo` 填的是索引自身(配置、脚本) | 29 | 官方,不动 |
| `repo` 填的是 `xlings-res` 镜像(FreeBSD 等的 sysroot) | 15 | star 不代表上游,不动 |
| 官方组织 | 20 | 不动 |
| `huxerui` | 1 | 暂时不加前缀,不动 |
| 第三方,已经带前缀(`farnaherry:*`) | 4 | 不用动 |
| 第三方,知名软件,只是发布仓库 star 少 | 6 | 不动 |
| 第三方小项目 | 7 | 第一批 |

第一批(定为 7 个,xim 和 mcpp-index 里都没有用 `xim:` 引用它们的地方):

| 现在 | 改为 |
|---|---|
| `seeme-report`、`seeme-server` | `2412322029:` |
| `hxlings` | `farnaherry:` |
| `gale` | `gale-labs:` |
| `mcpp-hooks-audioplayer` | `helantianshen:` |
| `openidea-mcpp` | `simewei:` |
| `deepsuki-qqnt` | `xiaojiang233:` |

不动的 6 个:`jdk-temurin`(6 个配方用 `xim:` 引用)、`jdk-corretto`、`arm-mingw-gcc`(`gcc.lua` 引用)、
`qemu-riscv`、`libthai`(`pango.lua` 引用)、`rosdep`。

做法:原文件加 `namespace`。影响:
- `xim:<名>` 失效;裸名在只有一家时照常解析。
- 安装目录从 `xim-x-<名>` 变为 `<前缀>-x-<名>`,已装用户会另装一份。
- 文档规定同一"程序名 + 版本"只能由一个包注册,已装旧包的用户装新包时可能冲突(未实测,试点时要测)。

## 7. 实测与未验证

实测(mcpp 2026.12.27.3,x86_64 Linux,模拟厂商库):
- 绑定包引用带前缀载荷:编译、链接、运行通过,消费者不加开关;两个版本各指各的二进制。
- `intel:dup` 与 `tz12323:dup` 共存,安装目录 `intel-x-dup`、`tz12323-x-dup`。
- 裸名有两家(含无前缀的 `xim:`)时报歧义,写全则可解析。
- `mcpp_prebuilt = "<前缀>:<名>@<版本>"` 可用;`xim:<前缀>:<名>` 取不到。

mcpp 源码(2026.12.27.3):自己索引的 `store` 是 `<MCPP_HOME>/xpkgs`(借用别处 registry 的配置除外),
xim 包在 `registry/data/xpkgs`;`xpkg_payload` 按 `{ns}-x-{name}` 遍历所有存储根。

全量扫描(2026-12-28):659 个描述符,652 个归档(每个平台、架构的最新版本,加地址形式不同的旧版本),
按文件头识别,30 个描述符带二进制。没覆盖到:`libaio`、`tensorvia-cpu`、`huxerui.interaction`、
`huxerui.map`(下载地址 404);地址形式相同的旧版本;上游源码里的构建脚本是否自行下载。
`paddle-inference` 下载中途断开,断开前已发现二进制。

仓库现状(API 查询):mcpp-index `main` 无保护、无 ruleset;xim-pkgindex `main` 有保护。
star 数为 2026-12-28 查询值,取 `repo` 字段,没有时取 `homepage`。

未验证:aarch64 / macOS / Windows;`mcpp pack` 搬移;xlings 直接使用载荷;CI 固定的 2026.12.27.1;
其他同名在 mcpp 修复前后的实际行为;迁移后已装用户的行为;fork `ci-base` 流程端到端(只读过工作流);
bot 读 fork 检查结果。

## 8. 待确认

1. `lume` 需要作者配合:是否由我们在其仓库开 issue;载荷前缀用 `weiwei201906:`(作者自己的产物)。
2. M2 按"包要用到的二进制"判定,加例外清单。若按"归档里有二进制就算",30 个里有 22 个是误报。
