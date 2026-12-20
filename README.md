# k-distributed-hlc

K0786 · 混合逻辑时钟 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

混合逻辑时钟(HLC)接收合并器，校验远程物理时钟漂移不超 max_drift，并保证合并后 (pt, lc) 严格大于本地与远程时间戳。

## 架构与安装

根门面 [`distributed_hlc.k`](distributed_hlc.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_hlc;`：

```sh
k add kense-labs/k-distributed-hlc --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_hlc.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：本地物理时钟 5、远程物理时钟 2..9、最大漂移 2 与逻辑计数共 32 组 HLC 合并。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
