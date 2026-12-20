# k-rpc-status

K0471 · 跨服务错误映射 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

跨服务 RPC 状态码（0..16）与 HTTP 状态码映射及幂等可重试判定。

## 架构与安装

根门面 [`rpc_status.k`](rpc_status.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import rpc_status;`：

```sh
k add kense-labs/k-rpc-status --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](rpc_status.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：标准 gRPC 0..16 状态码、越界非法码与可重试/客户端错误分类。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
