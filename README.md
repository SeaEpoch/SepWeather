## SepWeather

SepWeather 是一款基于 HarmonyOS Next 构建的天气鸿蒙手机应用程序，它使用 [VisualCrossing API](https://www.visualcrossing.com/weather-api) 显示指定地点的当前天气状况。

## 项目相关信息

|信息|内容|
|:--|:--|
| 应用模型 | Stage Model |
| Compatible SDK | 5.0.1(13) |
| Device Type | Phone |

## 项目展示

|**主页信息界面**|**天气详情界面**|**地址选择界面**|
|:-:|:-:|:-:|
| ![主页信息界面](./docs/imgs/Screenshot_2025-01-11T144032.png) | ![天气详情界面](./docs/imgs/Screenshot_2025-01-11T144122.png) | ![地址选择界面](./docs/imgs/Screenshot_2025-01-11T143830.png) |
|**软件图标**|**软件后台**||
|![软件图标](./docs/imgs/Screenshot_2025-01-11T144524.png)| ![软件后台](./docs/imgs/Screenshot_2025-01-11T144442.png) | 👉🏻 [视频演示](./docs/imgs/19yhs91uhqww12h98he91we1wiu.mp4) 👈🏻 |

## 快速开始

1. 获取 **VisualCrossing Weather API** 密钥。
2. 在 entry/src/main/ets/common/constants/CommonConstants.ets 文件中替换 VisualCrossing API 密钥（修改变量 `static readonly API_KEY` 的值）。
3. 编译并运行项目（注意：该程序涉及到关联性数据库的内容，故而无法使用 HUAWEI Previewer 运行，必须使用**设备管理器**新建一个**手机**设备进行调试）。

## 项目结构

```
C:.
├─common
│  ├─constants  // 常量及常函数定义
│  ├─database   // 数据库相关
│  │  └─tables  // 数据库表
│  └─utils      // 工具类（仅实现 Logger）
├─entryability
├─entrybackupability
├─pages
│      AboutAuthorPage.ets      // 关于作者页面
│      DetailedWeatherPage.ets  // 天气详情页面
│      LocationListPage.ets     // 地址选择页面
│      MainPage.ets             // 主页信息界面
│
├─view
│      InfoBarComponent.ets     // 信息栏组件（除了主页面不使用，其他页面均使用该信息栏作为顶部导航）
│      MainContentComponent.ets // 主页内容组件（显示天气主要信息的组件）
│
└─viewmodel
        ConstantsInterface.ets  // 常量接口
        LocationData.ets        // 地址数据类
```

## 其他声明

- 本项目仅用于学习交流，请勿用于商业用途。
- 本项目关于数据库方面的内容参考并大量借鉴了 [HarmonyOS Next 关系型数据库的示例代码](https://developer.huawei.com/consumer/cn/codelabsPortal/carddetails/tutorials_NEXT-Rdb)，特此声明。

## 开源协议

SepWeather（本项目）遵守 [GPL-3.0 license](./LICENSE) 开源证书。

