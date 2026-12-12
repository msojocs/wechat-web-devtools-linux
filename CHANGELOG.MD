# 2.02.2612010-1 / 2026-12-12
- update: devtools to v2.02.2612010

# 2.02.2609250-2 / 2026-11-29
- fix: CLI 吞掉第一个参数，`wechat-devtools-cli islogin` 等命令只打印帮助
- fix: CLI 的数据目录和 IDE 不一致：不认 `XDG_CONFIG_HOME`，且没有建 `app/Default`，报「请确保 IDE 已正确安装」
- fix: IDE 没在运行时，CLI 无法自行启动 IDE，一直等待端口
- feat: skyline support beta

# 2.02.2609250-1 / 2026-11-13
- update: devtools to v2.02.2609250
- fix: deb 包 control 的 Maintainer/Standards-Version 字段非法，dpkg-source 解析失败

# 2.02.2609240-3 / 2026-11-06
- fix: wechatide 从 IDE 当前的数据目录读取端口，修复服务已启动却无法连接的问题

# 2.02.2609240-2 / 2026-10-30
- fix: 重新打包 asar 后 wcc/wcsc 丢失执行权限，WXML 编译报错（#206）

# 2.02.2609240-1 / 2026-10-28
- update: devtools to v2.02.2609240

# 2.02.2608080-2 / 2026-10-11
- fix: 数据目录统一为 <userData>/app（原来是 <userData>/<app.asar 路径的 md5>），启动时自动迁移旧数据
- fix: cli 的数据目录同步到 <userData>/app/Default(.cli/.ide-status)
- fix: deb 包缺少 bin/wechatide，安装后无法使用 wechatide 命令（skill CLI）
- fix: skill 安装检查的 Linux 补丁只在 Linux 上生效，skill 复制到 macOS / Windows 使用时不再误判为未安装

# 2.02.2608080-1 / 2026-10-03
- update: devtools to v2.02.2608080

# 2.02.2608070-2 / 2026-09-23
- fix: skill安装及调用
- fix: 模拟器交互需要点击两次
- refactor: 移除node依赖
- fix: @swc/core模块异常

# 2.02.2608070-1 / 2026-09-12
- update: devtools to v2.02.2608070

# 2.02.2608060-2 / 2026-09-06
- update: compiler(Linux) v0.2.0

# 2.02.2608060-1 / 2026-09-05
- update: devtools to v2.02.2608060
- refactor: electron支持

# 2.01.2510290-2 / 2026-04-15
- fix: cli端口启动失败
- fix: 直接使用cli进行初次启动会报错

# 2.01.2510290-1 / 2026-03-28
- update: devtools to v2.01.2510290

# 2.01.2510280-2 / 2026-02-16
- fix: 终端无法使用

# 2.01.2510280-1 / 2026-02-01
- update: devtools to v2.01.2510280

# 2.01.2510260-3 / 2025-12-31
- fix: 不能进行覆盖粘贴

# 2.01.2510260-2 / 2025-12-29
- fix: 搜索无法使用

# 2.01.2510260-1 / 2025-12-27
- update: devtools to v2.01.2510260

# 2.01.2510250-2 / 2025-12-05
- fix: 代码没有高亮
- fix: 云开发右键“删除记录”缺失 #155

# 2.01.2510250-1 / 2025-11-28
- feat: skyline support
- update: devtools to v2.01.2510250
- update: compiler(Linux) v0.1.6

# 1.06.2504060-1 / 2025-10-30
- update: devtools to v1.06.2504060

# 1.06.2504030-1 / 2025-09-15
- refactor: 重构主题监听处理方案
- update: devtools to v1.06.2504030

# 1.06.2504010-2 / 2025-07-15
- fix: cli使用异常。#147

# 1.06.2504010-1 / 2025-07-05
- fix: 更新弹窗无法关闭。
- update: devtools to v1.06.2504010

# 1.06.2503290-3 / 2025-05-23
- update: compiler(Linux) v0.1.5
- fix: worker无法使用 #145

# 1.06.2503290-2 / 2025-05-02
- update: compiler(Linux) v0.1.4

# 1.06.2503290-1 / 2025-04-30

- update: node v16.11.0 (解决codebuddy无法使用。)
- perf: 替换float-pigment。
- update: devtools to v1.06.2503290

# 1.06.2412050-2 / 2025-02-17

- update: compiler(Linux) v0.1.3

# 1.06.2412050-1 / 2025-02-16

- update: devtools to v1.06.2412050
- update: compiler(Linux) v0.1.2

# 1.06.2412040-1 / 2025-01-16

- update: devtools to v1.06.2412040

# 1.06.2409140-3 / 2024-11-16

- fix: 多开实例会出现卡死的情况

# 1.06.2409140-2 / 2024-11-15

- perf: 不对Skyline插件进行初始化（不会弹窗）

# 1.06.2409140-1 / 2024-10-26

- update: devtools to v1.06.2409140

# 1.06.2407120-1 / 2024-09-28

- update: devtools to v1.06.2407120

# 1.06.2405020-4 / 2024-09-28

- fix: 视频无法播放的问题（#118）

# 1.06.2405020-3 / 2024-08-10

- update: compiler(Linux) v0.1.1

# 1.06.2405020-2 / 2024-07-13

- fix: mock 面板按钮点击无反应
- update: compiler(Linux) v0.1.0

# 1.06.2405020-1 / 2024-07-07

- update: devtools to v1.06.2405020
- update: compiler(Linux) v0.0.9

# 1.06.2402040-1 / 2024-05-03

- update: devtools to v1.06.2402040

# 1.06.2310080-2 / 2024-01-02

- fix: AppImage的cli使用会闪退

# 1.06.2310080-1 / 2023-12-30

- fix: AppImage的cli使用会闪退
- update: devtools to v1.06.2310080

# 1.06.2308310-3 / 2023-12-24

- update: compiler(Linux) v0.0.7

# 1.06.2308310-2 / 2023-11-10

- update: compiler(Linux) v0.0.6

# 1.06.2308310-1 / 2023-09-30

- update: devtools to v1.06.2308310

# 1.06.2307260-2 / 2023-09-23

- update: compiler(Linux) v0.0.5

# 1.06.2307260-1 / 2023-09-09

- update: node-pty to v1.0.0
- update: devtools to v1.06.2307260
- update: compiler(Linux) v0.0.4
- dprecated: wine version

# 1.06.2306020-1 / 2023-06-04

- update: devtools to v1.06.2306020
- update: nwjs 0.55.0 用以修复切换主题时标题栏重新出现的问题
- fix: 处理vscode-ripgrep安装失败

# 1.06.2301040-1 / 2023-01-21

- update: devtools to v1.06.2301040

# 1.06.2209070-1 / 2022-09-09

- update: devtools to v1.06.2209070

# 1.06.2208010-1 / 2022-09-04

- update: devtools to v1.06.2208010

# 1.06.2207210-1 / 2022-09-03

- update: devtools to v1.06.2207210
- update: compiler

# 1.06.2206090-2 / 2022-06-15

- fix: deepin icon

# 1.06.2206090-1 / 2022-06-13

- update: devtools to v1.06.2206090

# 1.06.2206020-1 / 2022-06-03

- update: devtools to v1.06.2206020

# 1.05.2204250-2 / 2022-05-11
- fix: 修复wcc编译器不支持单文件编译的bug（感谢 @2715851270 反馈）
- fix: 修复cli异常

# 1.05.2204250-1 / 2022-04-26
- update: devtools 1.05.2204250
- update: 跟进wcc编译器变更

# 1.05.2204180-2 / 2022-04-26
- feat: wcc,wcsc node模块懒加载template解析支持
- feat: wcc,wcsc node模块懒加载cut参数支持

# 1.05.2204180-1 / 2022-04-24
- update: devtools 1.05.2204180
- update: 跟进更新 wcc,wcsc node模块逻辑
- feat: wcc,wcsc编译器template解析支持

# 1.05.2203070-10 / 2022-04-22
- fix: 修正命令行入口
- fix: gsettings子进程未退出转为孤儿进程
- update: 优化主题监听

# 1.05.2203070-8 / 2022-04-10
- fix: 国内网络vscode-ripgrep安装失败的问题
- fix: 内部的更新检查界面无法正常使用（这个更新用处不大，仅用于让维护者知道存在更新）
- fix: 修复可能出现扩展宿主意外终止的问题
- feat: 主题深浅跟随系统变化，感谢icepie的参与
- update: 更新nwjs与nodejs

# 1.05.2203070-7 / 2022-03-19
- fix: cli
- 兼容ubuntu16.04

# 1.05.2203070-6 / 2022-03-19
- feat: wcc node模块支持wxml引用
- feat: wcc node模块支持自定义函数名

# 1.05.2203070-5 / 2022-03-18
- fix: 增强wcsc编译器

# 1.05.2203070-4 / 2022-03-12
- add: 增加wine版本的deb包

# 1.05.2203070-3 / 2022-03-11
- fix: 修复wcc常量操作问题
- fix: 修复deb打包细节问题

# 1.05.2203070-2 / 2022-03-10
- feat: wcc编译器懒加载支持wxml引用

# 1.05.2203070-1 / 2022-03-08
- upgrade: devtools 1.05.2203070
- fix: 编译器异常信息显示不完全

# 1.05.2203030-2 / 2022-03-07
- refactor: 规范版本号

# 0.24 / 2022-03-05
- fix: 编译异常的问题
- 处理一些包相关细节

# 0.23 / 2022-03-05
- upgrade devtools to 1.05.2203030

# 0.22 / 2022-03-03
- refactor: 使用低版本环境构建deb,提升兼容性

# 0.21 / 2022-03-02
- add: deb aur 打包格式

# 0.20 / 2022-02-28
- fix: node模块中编译器的可执行权限

# 0.19 / 2022-02-28
- 过渡版本，存在问题

# 0.16 / 2022-02-24
- feat: wcc编译器路径异常

# 0.15 / 2022-02-23
- feat: wcc编译器支持`debugWXS`选项

# 0.14 / 2022-02-22
- feat: 正式添加node版本的编译器

# 0.13 / 2022-02-20
- feat: wine弱依赖版本

# 0.12 / 2022-02-16
- fix: 版本管理中的“在终端打开”不可用

# 0.11 / 2022-02-15
- add: appimage打包版本

# 0.10 / 2022-02-06
- fix: 二维码真机调试不可用

# 0.9 / 2022-02-05
- fix: 修复Webview组件（涉及代码分析，插件商店）

# 0.8 / 2022-02-04
- fix: 云开发控制台不可用

# 0.7 / 2022-02-04
- add: 重新使用windows的编译器

# 0.6 / 2022-02-03
- fix: 可视化功能不可用

# 0.5 / 2022-02-02
- fix: 版本管理
- feat: node版本编译器
- remove: windows的编译器

# 0.4 / 2022-01-30
- fix: 创建终端时会崩溃的问题

# 0.3 / 2022-01-28
- 适配nwjs版本至0.53.1

# 0.2 / 2022-01-27
体验版