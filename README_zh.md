<div align="center">
<img alt="" src="https://24dim.com/_astro/0000.j2x77xnA_Z2oveuC.webp" style="display: inline-block;"/>
<h1>RGF_CJ</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/version-2.14.0-red" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.60.5~1.1.0-yellow" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-50+%25-blue" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-green" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-Computer_Graphics-8A2BE2" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/Apache_2.0_License-gold" style="display: inline-block;" />
<a href="https://gitcode.com/Cangjie-SIG/RGF_CJ"><img alt="" src="https://atomgit.com/Cangjie-SIG/RGF_CJ/star/2025top.svg" style="display: inline-block;" /></a>
</p>

## 介绍

&nbsp;&nbsp;&nbsp;&nbsp;RGF是Windows系统下基于Direct3D、Direct2D、DXGI、DirectWrite、WIC、GDI、GDIplus等技术开发的通用渲染框架（兼应用开发框架）。RGF仓颉版（后续简称"RGF"）基于RGF(C/C++版)封装优化而来。RGF为开发者提供轻量化、安全、高性能以及高度一致性的2D渲染能力以及常用的桌面应用开发工具，并且提供对接Direct3D的相关接口，以满足开发者对3D画面渲染的需求。在Windows开发方面，RGF在子包内也提供开箱即用的Windows API，确保熟悉Win32的开发者快速上手。此外，RGF还提供一些常用功能的封装（如XAudio2、MF），以辅助开发者实现音频、摄像头等扩展功能的管理。

### 教程与案例

####  教程、资料

RGF在线API文档[链接](https://24dim.com/zh_cn/authors/rzj/doc/rgf/article/v2_x/)

本项目长期维护，关注 [链接 Bilibili UID:3546853029185667](https://space.bilibili.com/3546853029185667)，观看视频教程与最新动态 !

更多参考内容详见：[使用说明](#使用说明)

### 项目特性

- 高度一致性的跨技术渲染结果

&nbsp;&nbsp;&nbsp;&nbsp;RGF支持用户按需选择底层技术实现，目前提供Direct2D和GDI/GDI+两种选择。当用户基于RGF框架完成开发后，可以无感切换到另一种底层技术实现中。RGF将会保障渲染结果的一致性。

- 渲染目标高度兼容

&nbsp;&nbsp;&nbsp;&nbsp;RGF支持各类窗口类型，包括但不限于：普通窗口、弹出式窗口、分层窗口（半透明）、异形窗口等。并且RGF支持基于绑定式渲染表面将内容渲染到非客户区（NC）或任意支持HDC的设备（例如：打印机）。

- 安全的使用机制

&nbsp;&nbsp;&nbsp;&nbsp;RGF采用生命周期的设计理念，将相关对象的创建、使用、销毁规范管理，力保开发者不会造成内存泄漏等问题。RGF内置生命周期管理宏，可实现自动管理相关对象的释放。

- 平台原生

&nbsp;&nbsp;&nbsp;&nbsp;RGF专注于Windows操作系统，无跨平台相关的冗余兼容代码和性能浪费。

- 线程安全

&nbsp;&nbsp;&nbsp;&nbsp;RGF核心渲染流程由C++侧原子操作保护，确保在系统多线程以及仓颉用户态线程下始终安全渲染。此外，锁机制带有超时保护，当出现极端意外情况时自动释放锁，避免程序长时间卡死。

### 源码目录

```shell
 .
 ├┈.gitignore ----------------------------------# GIT 忽略描述
 ├┈CHANGELOG.md --------------------------------# 修改更新日志
 ├┈cjpm.lock
 ├┈cjpm.toml
 ├┈LICENSE -------------------------------------# 开源许可描述
 ├┈README.md -----------------------------------# 整体介绍
 ├┈*.bat|py ------------------------------------# 自动编译脚本
 ├─doc/ ----------------------------------------# 文档目录，包括设计文档，API接口文档等
 │  ├─api/ -------------------------------------# 项目 API 接口文档
 │  ├─assets/ ----------------------------------# 文档资源文件
 │  └─course/ ----------------------------------# 教程课程文档
 ├─libs/ ---------------------------------------# 相关库文件存放目录
 │  ├┈*.a
 │  ├┈*.lib
 │  └┈*.dll
 ├─res/ ----------------------------------------# 测试依赖相关资源目录
 ├─src/ ----------------------------------------# 源码目录
 │  ├┈rgf.cj
 |  ├─protected_*/ -----------------------------# 内部辅助包
 │  ├─rgf_camera/ ------------------------------# 摄像头管理
 │  ├─rgf_audio/ -------------------------------# 音频管理
 │  ├─rgf_core/ --------------------------------# RGF库核心
 │  ├─rgf_cursor/ ------------------------------# 光标管理
 │  ├─rgf_icon/ --------------------------------# ICON图标管理
 │  ├─rgf_menu/ --------------------------------# 菜单管理
 │  ├─rgf_utils/ -------------------------------# RGF开发工具包
 │  ├─win_def/ ---------------------------------# Windows平台接口封装
 │  └─win_imm/ ---------------------------------# Windows平台输入法管理
 └─test/ ---------------------------------------# 测试相关源码
```

### 接口说明

主要类和函数接口说明，详见 [API](https://gitcode.com/Cangjie-SIG/RGF_CJ/blob/master/doc/feature_api.md)


## 使用说明

使用方法详见 [课程教程](https://gitcode.com/Cangjie-SIG/RGF_CJ/blob/master/doc/course/README.md)

### 案例代码

GUI控件的实现可参考此仓库代码：[链接](https://gitcode.com/raozj/RGF_UI)

课程代码与更多案例代码详见：[链接](https://gitcode.com/raozj/RGF_CJ_Example)

其它RGF项目详见合集：[链接](https://ai.gitcode.com/collections/1972846660882321410)

## 约束与限制

<table>
	<tr>
		<th>Windows 7<br/>(仓颉暂不支持)</th>
		<th>Windows 8<br/>(仓颉暂不支持)</th>
		<th>Windows 10</th>
		<th>Windows 11</th>
	</tr>
	<tr>
		<th>√</th>
		<th>√</th>
		<th>√</th>
		<th>√</th>
	</tr>
 </tr>
</table>

- RGF不同库版本所兼容的运行环境略有差异，具体差异如下：

 	- D3D兼容版(DX10)

 	>本版本最低支持<br/>
 	>`Windows 7、带 SP2 的 Windows Vista 和适用于 Windows Vista 的平台更新 [桌面应用 |UWP 应用]` <br/>
 	>并且后续支持与Direct3D互操作
 
 	- D3D兼容版(DX11)

 	>本版本最低支持<br/>
 	>`适用于 Windows 7 的Windows 8和平台更新 [桌面应用 |UWP 应用]` <br/>
 	>并且后续支持与Direct3D互操作
 
 	- 非D3D兼容版(D2D 1.0)

 	>本版本最低支持<br/>
 	>`Windows 7、带 SP2 的 Windows Vista 和适用于 Windows Vista 的平台更新 [桌面应用 |UWP 应用]` <br/>

 	- 非D3D兼容版(D2D 1.1)

 	>本版本最低支持<br/>
 	>`适用于 Windows 7 的Windows 8和平台更新 [桌面应用 |UWP 应用]` <br/>

 	- 屏蔽版本(暂无实现计划)

 	>本版本最低支持<br/>
 	>`Windows XP、Windows 2000 Professional [仅限桌面应用]`<br/>
 	>但本版本将会限制仅使用底层 GDI+ 技术，并且剔除 DirectWrite 的文本渲染能力

*(注' 以上各版本自身还区分启用并行加速和未启用并行加速、32位版本和64位版本)*

## 开源协议

详见文件：[LICENSE](./LICENSE)

## 联系方式 ##

![QQ群](https://24dim.com/other/qq%20group.png)
<a href="https://24dim.com/other/qq%20group.png"><img alt="QQ群" src="https://24dim.com/other/qq%20group.png" style="display: inline-block;" /></a>

'注：由于使用的是外链，部分平台可能无法在线预览，请下载文件后本地浏览，或者点击加载异常图标尝试跳转浏览。

## 参与贡献

欢迎大家提交PR、Issue，欢迎大家参与任何形式的贡献。