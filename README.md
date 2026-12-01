# lfs-docker

从一个已验证摘要的 RootFS 导入 Docker，并在容器内运行 shell。

运行 `./run.sh lfs.tar.zst SHA256 lfs:local`。接受 tar、gzip 和 zstd。仅在容器可执行后写入目标标签。独立 CI 使用 runner 架构的静态 BusyBox 做容器测试。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
