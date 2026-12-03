# 收录 libsystemd 262.2

`compat.libsystemd` 封装 systemd 发布的公共 C 接口。Linux 安装钩子使用上游 Meson 的 `libsystemd` 目标构建共享库，并通过 Meson 的安装清单复制公开头文件。包面向原生 glibc Linux。Meson 使用系统 Python 和它安装的 Jinja2 模块。XZ、LZ4 和 Zstandard 支持按名在构建时启用，对应共享库由上游在读取压缩内容时加载。

源码来自 GitHub 的 v262.2 标签归档，以 SHA-256 校验。自动更新跟踪同一标签和归档格式。打包时保留 LGPL 和上游附带的许可文件。

Debian 或 Ubuntu 的构建先决条件如下。其他发行版提供对应组件即可。

```sh
sudo apt-get install build-essential pkg-config meson ninja-build gperf rsync python3-jinja2 liblzma-dev liblz4-dev libzstd-dev
```

消费工程通过本地 Unix 数据报套接字验证 `sd_notify` 实际发送 `READY` 和 `STATUS`，无需运行 systemd 服务。索引工作区使用 `bash tests/run_members.sh libsystemd` 运行该用例。
