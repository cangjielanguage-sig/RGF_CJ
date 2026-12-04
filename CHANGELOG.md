# [2.16.1]

## Fix

+ 将 traversePixels 中的泛型函数改为普通函数，以规避 CFunc Lambda 内调用仓颉泛型导致的 `Internal Compiler Error: null pointer`

# [2.16.0]

## Feature

+ **新增 WinPure 纯净窗口类（无渲染能力）**：抽取无渲染父类 `WinPure`，仅具备基础窗口能力（窗口生命周期事件、消息处理、窗口方法等），类上不存在 `surface`、`draw()` 等渲染成员与渲染事件；
+ `WinPure` 同样实现 `IRenderEvent & IBindRenderEvent` 接口（空实现，不操作渲染表面），保持与渲染窗口在接口层面一致，`WinCore` 继承 `WinPure` 并覆写渲染事件；
+ `Substrate` 枚举新增 `Pure` 取值，`createWin()` 传 `Substrate.Pure` 时创建纯净窗口（C++ 侧不创建任何渲染表面，渲染回调可为空）；
+ `GFBase` 映射机制适配纯净窗口，渲染相关回调调用加类型防护，纯窗口自动跳过渲染逻辑；
+ 调整 `rgf_utils.cj`、`rgf_icon.cj`、`rgf_menu.cj` 等窗口参数类型为 `WinPure`，纯净窗口同样可使用窗口辅助方法；
+ **新增 test/CT/pure 纯净窗口测试项目**，演示 `WinPure` 创建无渲染窗口
+ WinBase 内置绑定 IBindEvent 接口（默认支持开发者覆写消息事件处理）

# [2.15.2]

## Feature

+ 对 rgf_auto_class.cj 中自动释放的设备相关、无关类，加入对 HashCode 的自动回收复用；

# [2.15.1]

## Feature

+ 加入对设备相关资源归属的 Debug 检查
+ 优化受保护代码结构；
+ 为所有资源加入 Hash 相关成员

# [2.15.0]

## Feature

+ 加入 rgf_auto_class.cj 自动释放的设备相关、无关类；
> 虽然较为推荐手动及时管理内存，但为了让使用者心智负担下降，还是直接提供内存安全的对象类型。得益于COM技术的引用计数，在仓颉侧通过 GC 释放后，C++ 侧自然会按序释放内存；

# [2.14.5]

## Feature

+ 加入 build.cj 自动化脚本，当程序编译完成并且项目目录下存在 logo.ico 文件时，将其设置为可执行程序的图标

# [2.14.4]

## Feature

+ 加入 setOptimalIcon 方法，辅助设置可执行程序图标
+ 公开部分 Win32 辅助方法

# [2.14.3]

## Feature

+ 调整窗口映射机制，使其支持多线程

# [2.14.2]

## Feature

+ 适配仓颉 1.1.0-alpha.20260109020000 (Nightly)，由于 Nightly 版本在 CFunc 包装下获取仓颉侧对象实例后，调用本应被覆写的函数时重载决议异常。因此需要迁移相关代码到仓颉侧对象实例中。
+ 调整 test/HLT/base 测试项目代码

# [2.14.1]

## Feature

+ 适配中心仓

# [2.14.0]

## Feature

+ **DLL 全量从 __stdcall 改为 __cdecl**
+ 所有调用约定从 __stdcall 改为 __cdecl

# [2.13.2]

## Feature

+ **DLL libRgf.dll 新增rApiMemBmpClassCreateBitmap()函数，通过尺寸创建内存位图**
+ MemBitmap 类新增 createBitmap() 函数

# [2.13.1]

## Feature

+ **DLL libRgf.dll 修订rApiDttClassFillRadialGradient()传参，避免使用画刷**
+ 调整 surface、layer 的径向绘制方法
+ 更新最新的API文档

# [2.13.0]

## Feature

+ **DLL libRgf.dll 增强MemBitmap，加入大量辅助方法，且允许操作图像内存**
+ 向MemBitma加如下方法：lock、unlock、getWidth、getHeight、getDpiX、getDpiY

# [2.12.0]

## Feature

+ **DLL libRgf.dll 加入rApiDttClassFillRadialGradient()接口**
+ 向surface、Layer、BindSurface加入径向绘制方法

# [2.11.3]

## Feature

+ 为菜单加入 setItemBitmaps() 函数，允许指定菜单位图

# [2.11.2]

## Feature

+ 修复 rgf_icon 对图标资源的处理方法

# [2.11.1]

## Feature

+ 优化部分参数命名

# [2.11.0]

## Feature

+ 优化命名参数名称，将 `pStrokeStyle` -> `strokeStyle`
+ 优化部分参数命名

# [2.10.2]

## Feature

+ 为窗口类 WinCore 新增 drawAsyn() 函数，以便于其它系统线程异步调用渲染
+ 调整 test/HLT/camera 案例，增强尺寸兼容性
+ 简化 wInvalidateRect() 传参

# [2.10.1]

## Feature

+ 对 IBindEvent 接口的默认实现，加入抛出异常的逻辑

# [2.10.0]

## Feature

+ **DLL 新增 rApiDctClassRefreshBitmap() 函数**
+ **DLL librgfmf.dll 库文件，专门提供便携的摄像头访问接口**
+ 新增 HLT/camera 相机使用测试项目
+ 新增 rgf.rgf_camera 子包，本包必须搭配 librgfmf.dll 库使用
+ surface 新增 refreshBitmap() 函数，可通过内存指针快速刷新位图图像

## Remove

+ 在RGF库下不再直接提供 libs/*.dll 等文件，需开发者自行下载合适版本并链接

# [2.9.9]

## Feature

+ 优化 RTimer 运行逻辑
+ cjc v1.0.4 迁移测试完成

# [2.9.8]

## Feature

+ **DLL 新增 rApiAudioUnloadAll() 接口**
+ rgf_audio 子包的 AudioManager 类新增 unloadAll() 成员方法

# [2.9.7]

## Bugfix

+ **DLL 解决 AudioManager.unloadAudio() 卸载未知成员时导致的崩溃问题**

# [2.9.6]

## Feature

+ 改进 IAutoEqSafe、IAutoEqFast 为线程安全的
+ 优化部分代码的阅读体验

# [2.9.5]

## Feature

+ 修订 win 包 API 命名规范，为后续扩展 API 做准备
+ 补充部分 Win32 开发中常用的 API

# [2.9.4]

## Bugfix

+ 修复 RTimer 在极端工况下无法取消的问题

# [2.9.3]

## Feature

+ 新增 rsEnd() 函数
+ 新增 wExitProcess() 系统API，退出进程

# [2.9.2]

## Bugfix

+ 解决时钟定时渲染模式下，窗口释放后一定概率由时钟触发内存泄漏的问题

# [2.9.1]

## Feature

+ 还原时钟、flag处理顺序
+ 增强时钟渲染代码健壮性

# [2.9.0]

## Feature

+ 调整 rendererDestroyed() -> rendererDestroy() 避免导致理解歧义

# [2.8.4]

## Feature

+ 进一步简化 IAutoEqSafe、IAutoEqFast

# [2.8.3]

## Feature

+ 解决 @AutoEq[mod=fast] 下的自动插入代码错误

# [2.8.2]

## Feature

+ @AutoEq[] 宏增强健壮性
+ 优化部分代码结构

# [2.8.1]

## Feature

+ @AutoEq[] 宏自动为类增加相关接口

# [2.8.0]

## Feature

+ 新增 @AutoEq[] 宏，简化开发流程（位于包 rgf.rgf_utils ）
+ 优化部分代码结构

# [2.7.17]

## Feature

+ 调整 ruFinished() 的返回值逻辑

# [2.7.16]

## Feature

+ 恢复分离的 Debug、Release 下的 UI 线程模型（Debug下SysThreadAndWait仍会有概率触发异常）

# [2.7.15]

## Feature

+ 统一 Debug、Release 下的 UI 线程模型
+ 修改 WinCore.create|createWin 对时间间隔的传参方式

# [2.7.14]

## Feature

+ 还原 SysThreadAndWait 模式下的处理形式，同时保留扩展可能

# [2.7.13]

## Feature

+ 解决 SysThreadAndWait 下 Debug 不退出问题，减轻主线程切换影响

# [2.7.12]

## Feature

+ 调整 SysThreadAndWait 模式下的仓颉主线程等待、恢复方式
+ 调整 RTimer ，增强对仓颉编译器的兼容性

# [2.7.11]

## Feature

+ 为EmKey加入对按键状态的访问函数

# [2.7.10]

## Feature

+ 独立RTimer到protected包，以供rgf_core使用
+ 在rgf_utils重新公开RTimer

# [2.7.9]

## Feature

+ 优化独立线程模式下的库初始化情况

# [2.7.8]

## Feature

+ 改进键盘枚举形式

# [2.7.7]

## Feature

+ 进一步丰富 Rect、FRect 的构造方法，增加基于边框的快速扩展

# [2.7.6]

## Feature

+ 为渲染表面、图层增加矩阵、抗锯齿属性

# [2.7.5]

## Bugfix

+ **DLL 修复 获取矩阵的无效问题**

# [2.7.4]

## Feature

+ 新增 Matrix(Matrix)、Matrix(Matrix3X3) 的 初始化形式
+ 新增 Matrix.copy() 方法，简化操作
+ 新增矩阵运算方面的简化方法

# [2.7.3]

## Feature

+ 新增 drawText() 的重载形式，简化传参
+ 为文本渲染部分增加简化方法

# [2.7.2]

## Feature

+ 新增 Path 的绘制重载方法

# [2.7.1]

## Feature

+ 新增 Rect、FRect 点位构造器

# [2.7.0]

## Feature

+ **DLL 新增 rApiAudioInitialize API**
+ **DLL 新增 rApiAudioShutdown API**
+ **DLL 新增 rApiAudioLoadAudio API**
+ **DLL 新增 rApiAudioUnloadAudio API**
+ **DLL 新增 rApiAudioPlay API**
+ **DLL 新增 rApiAudioStop API**
+ **DLL 新增 rApiAudioPause API**
+ **DLL 新增 rApiAudioResume API**
+ **DLL 新增 rApiAudioSetVolume API**
+ **DLL 新增 rApiAudioSetMasterVolume API**
+ **DLL 新增 rApiAudioStopAll API**
+ **DLL 新增 rApiAudioUpdate API**
+ 新增 rgf_audio 包，增加对 XAduio2 的音频播放支持

# [2.6.2]

## Feature

+ 修改内部定时重绘，将 Timer 依赖改为 RTimer
+ 迁移 RTimer 到 rgf_core 内，但保持在 rgf_utils 公开
+ 移除 rgf_core 内最基础的 std.runtime 依赖

# [2.6.1]

## Feature

+ 调整 draw 的实现位置，改由 IDraw 接口内部实现
+ 新增 cilp、drawClip 函数，简化常用操作

# [2.6.0]

## Feature

+ **DLL 新增 rApiDttClassSetClip API**
+ **DLL 新增 rApiDttClassClearClip API**
+ **DLL 新增 rApiDttClassHaveClip API**
+ 为 Layer、Surface、BindSurface 加入操作裁剪区域的能力

# [2.5.6]

## Feature

+ 为 Rect/FRect/Point/FPoint 新增运算操作、增加构建方法
+ 移除 IRect 接口内的 size、point 属性，改由FRect、Rect各自实现
+ 为 Layer、Surface、BindSurface 加入直接获取尺寸的方法

# [2.5.5]

## Feature

+ 新增 ISize<T> 接口
+ 新增 FSize 类型
+ 强化 Rect、FRect 类型，增加便于开发、运算的相关方法

# [2.5.4]

## Feature

+ **DLL 调整rApiDctClassReSetLayerSize函数入参**
+ 新增 resetLayerSize 数个新入参函数，实现更自由的图层操作
+ 增强 RectUtils 边界计算能力

# [2.5.3]

## Feature

+ 调整RTimer，使开发者主动取消时钟时，也能触发complete()函数（如果存在）

# [2.5.2]

## Feature

+ 优化BindSurface事件分发，与WinCore对齐
+ 进一步细分IRenderEvent、IBindRenderEvent接口 
+ 新增resetLayerSize新参数形式函数

# [2.5.1]

## Feature

+ 新增 IPoint、IRect 接口
+ 增强 RectUtils 边界计算能力

# [2.5.0]

## Feature

+ **DLL 调整rApiDctClassReSetLayerSize函数入参**
+ 新增 resetLayerSize 两个新入参函数，实现更自由的图层操作

# [2.4.4]

## Feature

+ 开放TextLayout的content、line成员
+ 基于 cjdoc v0.12.1 更新文档

# [2.4.3]

## Feature

+ 基于 cjdoc v0.11.2 更新文档

# [2.4.2]

## Feature

+ **DLL 优化渲染表面保存内容到文件、内存位图的兼容性**

# [2.4.1]

## Feature

+ 优化 @LifeCycle 宏，减少异常的影响

# [2.4.0]

## Feature

+ 调整 ICreater、Surface 中位图创建方法的命名方式

# [2.3.11]

## Feature

+ 修复文档错误
+ 基于 cjdoc v0.9.6 更新文档

# [2.3.10]

## Feature

+ 新增IRenderEvent接口
+ 新增IBindRenderEvent接口

# [2.3.9]

## Feature

+ 使用最新版本 cjdoc v0.6.0 更新API文档

# [2.3.8]

## Feature

+ 使用最新版本 cjdoc v0.4.3 更新API文档

# [2.3.7]

## Feature

+ 使用最新版本 cjdoc 解决prop最后一个")"被吞的问题

# [2.3.6]

## Feature

+ 调整 API 文档，修复链接与GitCode平台部分情况不匹配问题

# [2.3.5]

## Feature

+ 增强 @HookProc ，避免在无额外注入事件函数时，构建冗余的match

# [2.3.4]

## Bugfix

+ 解决 @HookProc 的默认值处理问题，改为调用父类

# [2.3.3]

## Feature

+ 增强 @HookProc 对含事件接口类的处理（允许含事件接口IEvnet/IBindEvent使用@HookProc宏并自动构建wndProc事件函数）

# [2.3.2]

## Feature

+ 增强 @HookProc 对 prop 绑定式的事件注入处理

# [2.3.1]

## Feature

+ 调整 onMDICreate 事件的宏代码生成结果

# [2.3.0]

## Feature

+ WinCore类事件注入方式，修改处理规则，监听式 -> 绑定式
+ 新增 IBindEvent 接口，满足事件注入新范式；（以往为“控件类继承式扩展”，新范式允许“控件类组合式扩展”）

# [2.2.3]

## Bugfix

+ 调整 WinCore 的判等和HashCode处理方式

# [2.2.2]

## Bugfix

+ 修正文档中对于兼容系统版本的阐述（仓颉运行时不支持Win8）
+ 调整部分阐述

# [2.2.1]

## Feature

+ 将 Safe<T> 和 AutoEquatable<T> 移入 rgf.utils 包
+ 将 AutoEquatable<T> 重命名为 IAutoEqSafe<T>
+ 新增 IAutoEqFast<T> 接口

# [2.2.0]

## Feature

+ 新增 rgf.utils 包
+ 将 RectUtils、ColorUtils 收纳入 rgf.utils 包
+ 新增 RTimer 定时器（更符合UI动画开发需求的定时器）
+ 新增 Tween 类替代 ruTween 函数
+ 移除 ruTween 函数、Tween 枚举

# [2.1.11]

## Feature

+ 调整接口命名 IAutoEquatable<T>

# [2.1.10]

## Feature

+ 优化 @LifeCycle 异常处理
+ 新增 AutoEquatable<T> 接口，自动化实现类比对

# [2.1.9]

## Feature

+ 调整 WinCore.show() 函数

# [2.1.8]

## Feature

+ 解决函数重复导致编译器无法选择的情况

# [2.1.7]

## Feature

+ 恢复 RunMode.CJMainThread 启动模式

# [2.1.6]

## Feature

+ 调整API文档

# [2.1.5]

## Feature

+ 调整菜单相关注释

# [2.1.4]

## Feature

+ 进一步补齐Win32事件一定量注释

# [2.1.3]

## Feature
+ 补齐一定量注释
+ 调整cjpm RGF_LANG 指定逻辑

# [2.1.2]

## Feature
+ 修改默认编译优化选项

# [2.1.1]

## Feature
+ 对RGF内的Win32 API命名规则进行优化
+ 对RGF入口函数以及rgfFinished进行命名优化

# [2.1.0]

## Feature

+ 新增 Safe<T> 泛型，实现 GC 自动接管设备无关资源
+ 优化函数命名：ruStrToWStr（原：rgfStrToWcharStr）
+ 优化函数命名：ruWStrToStr（原：rgfWcharStrToCharStr）
+ 优化函数命名：ruFree（原：rgfFree）
+ 优化函数命名：ruWStrlen（原：rgfWcharslen）
+ 优化函数命名：ruUllToPtr（原：rgfUll2Ptr）
+ 优化函数命名：ruLlToPtr（原：rgfll2Ptr）
+ 优化函数命名：ruTween（原：rgfTween）
+ 优化函数命名：rsInitialize（原：rgfInitialize）
+ 优化函数命名：rsDestroy（原：rgfDestroy）
+ 优化函数命名：rwRegister（原：rgfRegisterWinClass）
+ 优化函数命名：rwUnregister（原：rgfUnregisterWinClass）

# [2.0.6]

## Feature

+ 新增完整的注册表相关API
+ 适配Cangjie 1.0 LTS

# [2.0.5]

## Feature

+ 新增 Icon 类和 rgf_Icon 包

# [2.0.4]

## Feature

+ 新增Cursor类和 rgf_cursor 包

# [2.0.3]

## Feature

+ **DLL 新增贝塞尔路径百分比点位计算方法**
+ 增加Path路径静态方法用于预算匀速路径位置

# [2.0.0 bate...2.0.2]

## Feature

+ **修改接口、方法、成员变量 等相关内容的命名规范，简化开发**
+ **DLL 优化渲染后端一致性**
+ 还原阻塞机制(不阻塞会导致仓颉官方std库部分功能异常)
+ 在启动时增加阻塞模式选择
+ 增加判断RGF内部流程是否结束的函数
+ 移除所有重复的独立窗口方法
+ 新增部分Win方法
+ 新增窗口方法接口相关方法，加入时钟等能力
+ 新增组件批量移动方法

# [1.4.5]

## Bugfix

 + **DLL 优化窗口释放后C++侧窗口类成员赋值问题**

# [1.4.1]

## Bugfix

 + **DLL 调整窗口释放与窗口过程类成员化释放顺序**

 + 取消全局自动机对RGF库的初始化、释放接管
 + rgfMain 取消阻塞机制

# [1.3.3]

## Bugfix

+ **DLL 修复GDIplus下蒙版绘制仅支持位图画刷的问题**
+ **DLL 优化手动销毁调用链**

# [1.3.2]

## Bugfix

+ **DLL 修复蒙版图层式渲染指针问题**
+ **DLL 拆分蒙版渲染 API**

+ 窗口常用方法接口调整部分方法参数
+ Proc公开大量接口，修订部分方法空指针判定
+ 加强 @HookProc 健壮性

# [1.3.1]

## Bugfix

+ **DLL 修复文件加载部分对象未释放问题**

## Feature

+ **DLL 增加API rApiMemBmpClassTraversePixels**

+ MemBitmap 增加 traversePixels 函数

# [1.2.2]

## Feature
+ 完成对 0.59.6 版本适配（但并非普适的方法，不建议基于此版本开发）

# [1.2.1]

## Bugfix

+ 修复 Layer 宏对象指针多继承接口缺失

# [1.2.0]

## Feature
+ **DLL 增加API rApiMemBmpClassSaveBitmapToFile**
+ **DLL 增加API rApiSfcutsClassSaveBitmapToMemory**
+ **DLL 增加API rApiMemBmpClassSaveLayerToFile**
+ **DLL 增加API rApiSfcutsClassSaveLayerToMemory**

+ Renderer 增加 saveImgToFile 重载函数

# [1.1.0]

## Feature
+ **DLL 增加API rApiMemBmpClassSaveToFile**
+ **DLL 增加API rApiSfcutsClassSaveSurfaceToMemory**

+ Renderer 增加 saveImgToFile 重载函数
+ MemBitmap 增加 saveToFile 函数

# [1.0.2]

## Feature
+ 增加 @Dependent() 全局依赖宏

# [1.0.1]

## Feature

+ 适配 0.58.3 版本编译器

# [1.0.0]

## Feature

+ 增加 @Paint 宏错误调用链编译期错误提示
+ 一定程度上适配了代码在 cangjie 0.53.4 版本上的适配度

## Bugfix

+ 修复 @Paint 宏错误嵌套调用链的参数补齐

# [1.0.0]

## Feature

+ 添加 @Painter 和 @Paint 宏，自动管理绘制方法
+ 添加生命周期管理宏 @LifeCycle，自动接管设备相关资源、设备无关资源
+ 添加跳过宏 @Skip，跳过接管设备无关资源
+ 添加置换宏 @Abbr，允许以 # + H16 值表示色彩
+ 添加事件钩子宏 @HookProc，允许自动挂钩事件
+ 添加绘制者宏 @Painter，自动包装绘制方法
+ 添加 IEvent 接口，扩展窗口类事件回调
+ 新增大量类、枚举、接口
+ C++侧引入原子锁以及超时保护机制

## Bugfix

+ 解决由于仓颉侧用户态线程切换导致的渲染流程崩溃问题

<br>

# [0.57.3]

## Feature

+ 添加桌面光标定位获取方法
+ 添加根据坐标获取所属显示器工作区宽高方法

<br>

# [0.55.7]

## Feature

+ 追加 BindSurface 实现绑定式渲染

## Bugfix

+ 修改C++侧主窗口标志初始值未初始化导致的随机跳出消息循环问题

## Remove

+ Remove 移除独立的 LayoutWindow 接口，改为统一创建方法
