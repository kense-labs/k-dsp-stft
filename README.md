# k-dsp-stft

K1562 · 短时频谱 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 短时傅里叶变换(STFT)分帧与频点规划器，校验 2 的幂窗口长与步移 hop<=fft_size，计算总帧数与单边频点数。

## 架构与安装

根门面 [`dsp_stft.k`](dsp_stft.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_stft;`：

```sh
k add kense-labs/k-dsp-stft --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_stft.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：信号长度、FFT 窗长(256/300)与步移 hop(0..512)共 24 组 STFT 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
