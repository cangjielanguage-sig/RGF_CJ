# 类

<h2 id="class-WinCore">class WinCore</h2>

RGF窗口核心
- 代码

```cj
public open class WinCore <: ToString & Hashable & Equatable < WinCore >
```
<h3 id="func-=WinCore">func !=(WinCore)</h3>

窗口类不相等判断
- 参数

|名称|类型|描述|
|---|---|---|
|rhs|WinCore||
- 返回

|描述|
|---|
|是否不同|
- 代码

```cj
public operator func !=(rhs: WinCore): Bool
```
<h3 id="func-==WinCore">func ==(WinCore)</h3>

窗口类相等判断
- 参数

|名称|类型|描述|
|---|---|---|
|rhs|WinCore||
- 返回

|描述|
|---|
|是否相同|
- 代码

```cj
public operator func ==(rhs: WinCore): Bool
```
<h3 id="func-beforeCreate">func beforeCreate()</h3>

事件 - 创建之前
> 当调用 createWin 后，本事件最先触发，但此时渲染表面尚未创建

- 代码

```cj
public open func beforeCreate(): Unit
```
<h3 id="func-beforeDestroy">func beforeDestroy()</h3>

事件 - 窗口销毁前
> 本事件触发在窗口即将销毁之前，此时渲染表面已经释放

- 代码

```cj
public open func beforeDestroy(): Unit
```
<h3 id="func-createDeviceResources">func createDeviceResources()</h3>

事件 - 创建设备相关/渲染相关资源
> 本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放

- 代码

```cj
public open func createDeviceResources(): Bool
```
<h3 id="func-createWinWinContextStringInt32Int32Int32Int32RgfHwndUInt32UInt32SubstrateBoolBackGroundModUInt32">func createWin(WinContext,String,Int32,Int32,Int32,Int32,RgfHwnd,UInt32,UInt32,Substrate,Bool,BackGroundMod,UInt32)</h3>

创建窗口
- 参数

|名称|类型|描述|
|---|---|---|
|winCtxt|WinContext|窗口类上下文|
|lpWindowName|String|窗口名|
|x|Int32|左边|
|y|Int32|顶边|
|nWidth|Int32|宽度|
|nHeight|Int32|高度|
|hWndParent|RgfHwnd|父窗口句柄(0则为桌面)|
|dwStyle|UInt32|窗口风格|
|dwExStyle|UInt32|窗口扩展风格|
|substrate|Substrate|底层技术(推荐:Direct2D)|
|layered|Bool|窗口是否半透明|
|bgMod|BackGroundMod|背景模式(是否在擦除事件中也进行渲染，建议否)|
|drawInterval|UInt32|绘制间隔(控件填0,游戏填写需要的间隔，单位毫秒)|
- 返回

|描述|
|---|
|窗口句柄|
- 代码

```cj
public func createWin(winCtxt: WinContext, lpWindowName: String, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32, hWndParent: RgfHwnd, dwStyle: UInt32, dwExStyle!: UInt32 = WinStyleEx.e2n(WinStyleEx.Default), substrate!: Substrate = Substrate.Direct2D, layered!: Bool = false, bgMod!: BackGroundMod = BackGroundMod.CoverNotDraw, drawInterval!: UInt32 = 0): RgfHwnd
```
<h3 id="func-createdRgfHwndInt32Int32Int32Int32">func created(RgfHwnd,Int32,Int32,Int32,Int32)</h3>

事件 - 窗口已创建
> 当窗口创建完成后，会触发本事件

- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|窗口句柄|
|x|Int32|左边|
|y|Int32|顶边|
|nWidth|Int32|宽度|
|nHeight|Int32|高度|
- 代码

```cj
public open func created(hwnd: RgfHwnd, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32): Unit
```
<h3 id="func-destroyDeviceResources">func destroyDeviceResources()</h3>

事件 - 销毁设备相关/渲染相关资源
> 本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源

- 代码

```cj
public open func destroyDeviceResources(): Bool
```
<h3 id="func-destroyWin">func destroyWin()</h3>

销毁窗口
> 本方法用于程序主动触发销毁，当用户关闭窗口或是父窗口被销毁时，当前窗口都会自动销毁并且释放相关资源

- 代码

```cj
public open func destroyWin()
```
<h3 id="func-destroyed">func destroyed()</h3>

事件 - 窗口已销毁
> 本事件为窗口生命周期的终结，此时窗口已被释放

- 代码

```cj
public open func destroyed(): Unit
```
<h3 id="func-drawOptionRect">func draw(Option<Rect>)</h3>

调用渲染
> 调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染

- 参数

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形(留空表示全量重绘)|
- 返回

|描述|
|---|
|是否成功调用|
- 代码

```cj
@When[debug]
public func draw(wRect!: Option < Rect >= Option.None): Bool
```
<h3 id="func-drawOptionRect">func draw(Option<Rect>)</h3>

调用渲染
> 调用成功并不代表渲染次数加一，为了确保渲染线程安全，当并发渲染请求过多时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染

- 参数

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形(留空表示全量重绘)|
- 返回

|描述|
|---|
|是否成功调用|
- 代码

```cj
@When[! debug]
public func draw(wRect!: Option < Rect >= Option.None): Bool
```
<h3 id="func-hashCode">func hashCode()</h3>

窗口类哈希值
- 返回

|描述|
|---|
|唯一值|
- 代码

```cj
public func hashCode(): Int64
```
<h3 id="func-init">func init()</h3>

初始化类
- 代码

```cj
public init()
```
<h3 id="func-isCreated">func isCreated()</h3>

窗口是否已经创建
- 返回

|描述|
|---|
|是否创建|
- 代码

```cj
public func isCreated(): Bool
```
<h3 id="func-isRenderingAllowed">func isRenderingAllowed()</h3>

当前窗口是否允许渲染
- 返回

|描述|
|---|
|是否允许渲染|
- 代码

```cj
public func isRenderingAllowed(): Bool
```
<h3 id="func-listenBeforeCreate-Bool">func listenBeforeCreate(()->Bool)</h3>

监听式事件 - 创建之前
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->Bool||
- 代码

```cj
public func listenBeforeCreate(callback:() -> Bool)
```
<h3 id="func-listenBeforeDestroy-Bool">func listenBeforeDestroy(()->Bool)</h3>

监听式事件 - 窗口销毁前
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->Bool||
- 代码

```cj
public func listenBeforeDestroy(callback:() -> Bool)
```
<h3 id="func-listenCreateDeviceResources-BoolBool">func listenCreateDeviceResources(()->(Bool,Bool))</h3>

监听式事件 - 创建设备相关/渲染相关资源
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->(Bool,Bool)||
- 代码

```cj
public func listenCreateDeviceResources(callback:() ->(Bool, Bool))
```
<h3 id="func-listenCreatedRgfHwndInt32Int32Int32Int32-Bool">func listenCreated((RgfHwnd,Int32,Int32,Int32,Int32)->Bool)</h3>

监听式事件 - 窗口已创建
- 参数

|名称|类型|描述|
|---|---|---|
|callback|(RgfHwnd,Int32,Int32,Int32,Int32)->Bool||
- 代码

```cj
public func listenCreated(callback:(hwnd: RgfHwnd, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32) -> Bool)
```
<h3 id="func-listenDestroyDeviceResources-BoolBool">func listenDestroyDeviceResources(()->(Bool,Bool))</h3>

监听式事件 - 销毁设备相关/渲染相关资源
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->(Bool,Bool)||
- 代码

```cj
public func listenDestroyDeviceResources(callback:() ->(Bool, Bool))
```
<h3 id="func-listenDestroyed-Bool">func listenDestroyed(()->Bool)</h3>

监听式事件 - 窗口已销毁
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->Bool||
- 代码

```cj
public func listenDestroyed(callback:() -> Bool)
```
<h3 id="func-listenOnPaintRect-Bool">func listenOnPaint((Rect)->Bool)</h3>

监听式事件 - 绘制
- 参数

|名称|类型|描述|
|---|---|---|
|callback|(Rect)->Bool||
- 代码

```cj
public func listenOnPaint(callback:(wRect: Rect) -> Bool)
```
<h3 id="func-listenRendererCreatedSurface-Bool">func listenRendererCreated((Surface)->Bool)</h3>

监听式事件 - 渲染表面已创建
- 参数

|名称|类型|描述|
|---|---|---|
|callback|(Surface)->Bool||
- 代码

```cj
public func listenRendererCreated(callback:(cSfc: Surface) -> Bool)
```
<h3 id="func-listenRendererDestroyed-Bool">func listenRendererDestroyed(()->Bool)</h3>

监听式事件 - 窗口渲染表面将释放
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->Bool||
- 代码

```cj
public func listenRendererDestroyed(callback:() -> Bool)
```
<h3 id="func-listenWndProcRgfHwndUInt32UInt64Int64-Int64Bool">func listenWndProc((RgfHwnd,UInt32,UInt64,Int64)->(Int64,Bool))</h3>

监听式事件 - 窗口主过程函数
- 参数

|名称|类型|描述|
|---|---|---|
|callback|(RgfHwnd,UInt32,UInt64,Int64)->(Int64,Bool)||
- 代码

```cj
public func listenWndProc(callback:(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64) ->(Int64, Bool))
```
<h3 id="func-onPaintRect">func onPaint(Rect)</h3>

事件 - 绘制
> 当窗口需要重新绘制时，会通过本事件传递需要重绘的部分

- 参数

|名称|类型|描述|
|---|---|---|
|wRect|Rect|需要重绘的矩形|
- 代码

```cj
public open func onPaint(wRect: Rect): Unit
```
<h3 id="func-rendererCreatedSurface">func rendererCreated(Surface)</h3>

事件 - 渲染表面已创建
> 本事件触发在渲染表面创建后，但此时设备相关资源尚未创建

- 参数

|名称|类型|描述|
|---|---|---|
|cSfc|Surface|渲染表面对象(在后续事件中通过surface成员变量访问)|
- 代码

```cj
public open func rendererCreated(cSfc: Surface): Unit
```
<h3 id="func-rendererDestroyed">func rendererDestroyed()</h3>

事件 - 窗口渲染表面将释放
> 本事件触发在渲染表面即将创建前，此时设备相关资源已经释放

- 代码

```cj
public open func rendererDestroyed(): Unit
```
<h3 id="func-toString">func toString()</h3>

转文本
- 返回

|描述|
|---|
|格式化文本对象本方法将内部内容转换为格式化字符串|
- 代码

```cj
public override open func toString(): String
```
<h3 id="func-wndProcRgfHwndUInt32UInt64Int64">func wndProc(RgfHwnd,UInt32,UInt64,Int64)</h3>

事件 - 窗口主过程函数
> 当窗口开始创建的那一刻，所有窗口相关消息都会触发本事件

- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|窗口句柄|
|uMsg|UInt32|窗口消息|
|wParam|UInt64|参数|
|lParam|Int64|参数|
- 代码

```cj
public open func wndProc(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64): Int64
```
<h3 id="prop-hWnd-RgfHwnd">prop hWnd: RgfHwnd</h3>

窗口句柄
- 代码

```cj
public prop hWnd: RgfHwnd
```
<h3 id="let-surface">let surface</h3>

窗口渲染表面
- 代码

```cj
public let surface: Surface = Surface()
```
