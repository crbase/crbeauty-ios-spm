# crbeauty-ios-spm

美颜能力插件的 Swift Package Manager 分发仓库。仓库内只有包清单，二进制以 XCFramework 形式随每个版本的 Release 发布。

| 项目 | 说明 |
| --- | --- |
| 产品名 | `CRBeauty` |
| 组成 | `CRBeauty` + 三个算法组件 `vnn_core_ios` / `vnn_face_ios` / `vnn_kit_ios` |
| 语言 | Objective-C，无需在业务代码中调用 |
| 支持架构 | 仅真机 `arm64` |
| 最低系统 | iOS 9.0 |
| 许可证 | MIT |

## Requirements

- Xcode 15.0 及以上
- iOS 9.0 及以上
- Swift 5.9 及以上

## Installation

### Swift Package Manager

在 Xcode 中打开 `File > Add Package Dependencies…`，输入仓库地址：

```
https://github.com/crbase/crbeauty-ios-spm.git
```

`Dependency Rule` 选择 `Up to Next Major Version`，添加时勾选产品 `CRBeauty`。

也可以在 `Package.swift` 中声明：

```swift
dependencies: [
    .package(url: "https://github.com/crbase/crbeauty-ios-spm.git", from: "1.1.0")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "CRBeauty", package: "crbeauty-ios-spm")
        ]
    )
]
```

## Usage

本模块是能力插件，不提供对外接口。把它加入 target 依赖即可，不需要 `import`，也不需要在代码中实例化或调用。

集成后四个动态库会随包一起嵌入 App 的 `Frameworks` 目录并自动签名，由主 SDK 在运行时按需加载。

## 关于架构

**仅提供真机 `arm64` 切片，没有模拟器切片。**

这是上游算法库的限制，在模拟器上无法运行。用 Swift Package Manager 集成时：

- 真机构建：正常链接、嵌入
- 模拟器构建：SwiftPM 会跳过本模块，构建可以通过，但模拟器上不具备美颜能力

如果工程需要在模拟器上编译，**不要在代码里 `import` 或引用本模块的符号**，否则会因找不到模块而编译失败。

## License

MIT，详见 [LICENSE](LICENSE)。随包分发的算法组件版权归其各自所有者。
