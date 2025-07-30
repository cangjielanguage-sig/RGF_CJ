# RGF 核心设计

`RGF`是一个`Windows`系统下基于`Direct3D`、`Direct2D`、`DXGI`、`DirectWrite`、`WIC`、`GDI`、`GDIplus`等技术开发的通用渲染框架。`RGF`屏蔽了底层技术的差异，确保不论开发者选择何种底层技术都能得到高度一致的渲染结果。此外，`RGF`将`Windows`窗口过程封装入类，确保各窗口消息队列之间的独立性，并且提供生命周期函数，简化开发过程。`RGF`基于`Windows`系统线程为核心`UI`线程，渲染与仓颉用户态线程分离。`RGF`还提供便于开发的相关方法，诸如：缓动函数、色彩插值、矩形运算等。关于`RGF`的核心设计内容详见下文。

## 技术架构图

<img alt="" src="./assets/architecture.png" style="display: inline-block;" width=100%/>

## 生命周期

<img alt="" src="./assets/lifecycle.png" style="display: inline-block;" width=100%/>

## RGF 类 / 接口概述

主要类和函数接口说明，详见 [API](./feature_api.md)

## 使用建议

开发者在使用`RGF`时，可通过本文档及接口文档开发。但随着涉及领域的深入，开发者可能会需要深入了解底层技术。因此，以下列举出开发者可能会使用的相关知识链接：

 - [Direct2D](https://learn.microsoft.com/zh-cn/windows/win32/direct2d/getting-started-with-direct2d?redirectedfrom=MSDN)
 - [GDI](https://learn.microsoft.com/zh-cn/windows/win32/gdi/windows-gdi)
 - [GDI+](https://learn.microsoft.com/zh-cn/windows/win32/gdiplus/-gdiplus-gdi-start)
 - [DXGI](https://learn.microsoft.com/zh-cn/windows/win32/direct3ddxgi/dx-graphics-dxgi)
 - [Direct3D](https://learn.microsoft.com/zh-cn/windows/win32/getting-started-with-direct3d)
 - [DirectWrite](https://learn.microsoft.com/zh-cn/windows/win32/directwrite/direct-write-portal)
 - [WIC](https://learn.microsoft.com/zh-cn/windows/win32/wic/-wic-programming-guide)
 - [PPL](https://learn.microsoft.com/zh-cn/cpp/parallel/concrt/parallel-patterns-library-ppl?view=msvc-170)
 - [Win32](https://learn.microsoft.com/zh-cn/windows/win32/desktop-programming)