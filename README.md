# k-image-exif

K1416 · 拍摄信息 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K EXIF 拍摄标签解析器，校验 Exif\0\0 魔数、方向码(1..8)、有理数分母非零约束与 ISO/曝光计算。

## 架构与安装

根门面 [`image_exif.k`](image_exif.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import image_exif;`：

```sh
k add kense-labs/k-image-exif --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](image_exif.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：EXIF 头标志、方向码 0..9、曝光分母 0/1000 与 ISO 组合共 40 组 EXIF 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
