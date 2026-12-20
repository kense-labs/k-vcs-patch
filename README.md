# k-vcs-patch

K0924 · 源码补丁应用 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

源码补丁块（hunk）应用器，校验目标偏移与旧上下文行精确匹配后再计算应用后总行数，上下文错位拒绝打补丁。

## 架构与安装

根门面 [`vcs_patch.k`](vcs_patch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_patch;`：

```sh
k add kense-labs/k-vcs-patch --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_patch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：文件行数、补丁偏移、旧上下文匹配与新行数共 32 组补丁应用校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
