# k-workflow-runner

K0945 · 并发作业调度 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

并发作业调度器，在最大并发配额内派发就绪作业，并在 fail_fast 激活且已有失败作业时立即停止新派发并取消待运行任务。

## 架构与安装

根门面 [`workflow_runner.k`](workflow_runner.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_runner;`：

```sh
k add kense-labs/k-workflow-runner --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_runner.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：就绪数、运行中数、失败数、最大并发数与 fail_fast 开关共 32 组调度决策。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
