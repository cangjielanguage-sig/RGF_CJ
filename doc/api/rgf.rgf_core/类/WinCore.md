# 类

<h2 id="class-wincore">class WinCore</h2>

```cj
public open class WinCore <: ToString & Hashable & Equatable < WinCore > & IRenderEvent & IBindRenderEvent
```
RGF窗口核心
<h3 id="func-=wincore">func !=(WinCore)</h3>

```cj
public operator func !=(rhs: WinCore): Bool
```
窗口类不相等判断

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|WinCore||

返回: 

- 是否不同

异常: 

- 若请求时窗口未创建，则抛出异常 

<h3 id="func-==wincore">func ==(WinCore)</h3>

```cj
public operator func ==(rhs: WinCore): Bool
```
窗口类相等判断

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|WinCore||

返回: 

- 是否相同

异常: 

- 若请求时窗口未创建，则抛出异常 

<h3 id="func-beforecreate">func beforeCreate()</h3>

```cj
public open func beforeCreate(): Unit
```
事件 - 创建之前

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当调用 createWin 后，本事件最先触发，但此时渲染表面尚未创建</p>

<h3 id="func-beforedestroy">func beforeDestroy()</h3>

```cj
public open func beforeDestroy(): Unit
```
事件 - 窗口销毁前

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在窗口即将销毁之前，此时渲染表面已经释放</p>

<h3 id="func-createdeviceresources">func createDeviceResources()</h3>

```cj
public open func createDeviceResources(): Bool
```
事件 - 创建设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放</p>

<h3 id="func-createwinwincontextstringint32int32int32int32rgfhwnduint32uint32substrateboolbackgroundmoduint32">func createWin(WinContext,String,Int32,Int32,Int32,Int32,RgfHwnd,UInt32,UInt32,Substrate,Bool,BackGroundMod,UInt32)</h3>

```cj
public func createWin(winCtxt: WinContext, lpWindowName: String, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32, hWndParent: RgfHwnd, dwStyle: UInt32, dwExStyle!: UInt32 = WinStyleEx.e2n(WinStyleEx.Default), substrate!: Substrate = Substrate.Direct2D, layered!: Bool = false, bgMod!: BackGroundMod = BackGroundMod.CoverNotDraw, drawInterval!: UInt32 = 0): RgfHwnd
```
创建窗口

参数: 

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

返回: 

- 窗口句柄

<h3 id="func-createdrgfhwndint32int32int32int32">func created(RgfHwnd,Int32,Int32,Int32,Int32)</h3>

```cj
public open func created(hwnd: RgfHwnd, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32): Unit
```
事件 - 窗口已创建

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当窗口创建完成后，会触发本事件</p>

参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|窗口句柄|
|x|Int32|左边|
|y|Int32|顶边|
|nWidth|Int32|宽度|
|nHeight|Int32|高度|

<h3 id="func-destroydeviceresources">func destroyDeviceResources()</h3>

```cj
public open func destroyDeviceResources(): Bool
```
事件 - 销毁设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源</p>

<h3 id="func-destroywin">func destroyWin()</h3>

```cj
public open func destroyWin()
```
销毁窗口

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本方法用于程序主动触发销毁，当用户关闭窗口或是父窗口被销毁时，当前窗口都会自动销毁并且释放相关资源</p>

<h3 id="func-destroyed">func destroyed()</h3>

```cj
public open func destroyed(): Unit
```
事件 - 窗口已销毁

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为窗口生命周期的终结，此时窗口已被释放</p>

<h3 id="func-drawoptionrect">func draw(Option<Rect>)</h3>

```cj
@When[debug]
public func draw(wRect!: Option < Rect >= Option.None): Bool
```
调用渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形(留空表示全量重绘)|

返回: 

- 是否成功调用

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-drawoptionrect">func draw(Option<Rect>)</h3>

```cj
@When[! debug]
public func draw(wRect!: Option < Rect >= Option.None): Bool
```
调用渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>调用成功并不代表渲染次数加一，为了确保渲染线程安全，当并发渲染请求过多时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形(留空表示全量重绘)|

返回: 

- 是否成功调用

<h3 id="func-hashcode">func hashCode()</h3>

```cj
public func hashCode(): Int64
```
窗口类哈希值

返回: 

- 唯一值

<h3 id="func-init">func init()</h3>

```cj
public init()
```
初始化类

<h3 id="func-iscreated">func isCreated()</h3>

```cj
public func isCreated(): Bool
```
窗口是否已经创建

返回: 

- 是否创建

<h3 id="func-isrenderingallowed">func isRenderingAllowed()</h3>

```cj
public func isRenderingAllowed(): Bool
```
当前窗口是否允许渲染

返回: 

- 是否允许渲染

<h3 id="func-onpaintrect">func onPaint(Rect)</h3>

```cj
public open func onPaint(wRect: Rect): Unit
```
事件 - 绘制

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当窗口需要重新绘制时，会通过本事件传递需要重绘的部分</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Rect|需要重绘的矩形|

<h3 id="func-renderercreatedsurface">func rendererCreated(Surface)</h3>

```cj
public open func rendererCreated(cSfc: Surface): Unit
```
事件 - 渲染表面已创建

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面创建后，但此时设备相关资源尚未创建</p>

参数: 

|名称|类型|描述|
|---|---|---|
|cSfc|Surface|渲染表面对象(在后续事件中通过surface成员变量访问)|

<h3 id="func-rendererdestroyed">func rendererDestroyed()</h3>

```cj
public open func rendererDestroyed(): Unit
```
事件 - 窗口渲染表面将释放

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面即将创建前，此时设备相关资源已经释放</p>

<h3 id="func-tostring">func toString()</h3>

```cj
public override open func toString(): String
```
转文本

返回: 

- 格式化文本对象本方法将内部内容转换为格式化字符串

<h3 id="func-wndprocrgfhwnduint32uint64int64">func wndProc(RgfHwnd,UInt32,UInt64,Int64)</h3>

```cj
public open func wndProc(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64): Int64
```
事件 - 窗口主过程函数

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当窗口开始创建的那一刻，所有窗口相关消息都会触发本事件</p>

参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|窗口句柄|
|uMsg|UInt32|窗口消息|
|wParam|UInt64|参数|
|lParam|Int64|参数|

<h3 id="prop-bindbeforecreate-option---unit-">prop bindBeforeCreate: Option <() -> Unit ></h3>

```cj
public mut prop bindBeforeCreate: Option <() -> Unit >
```
绑定式事件 - 创建之前
<h3 id="prop-bindbeforedestroy-option---unit-">prop bindBeforeDestroy: Option <() -> Unit ></h3>

```cj
public mut prop bindBeforeDestroy: Option <() -> Unit >
```
绑定式事件 - 窗口销毁前
<h3 id="prop-bindcreatedeviceresources-option---bool-">prop bindCreateDeviceResources: Option <() -> Bool ></h3>

```cj
public mut prop bindCreateDeviceResources: Option <() -> Bool >
```
绑定式事件 - 创建设备相关/渲染相关资源
<h3 id="prop-bindcreated-option-hwnd-rgfhwnd-x-int32-y-int32-nwidth-int32-nheight-int32---unit-">prop bindCreated: Option <(hwnd: RgfHwnd, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32) -> Unit ></h3>

```cj
public mut prop bindCreated: Option <(hwnd: RgfHwnd, x: Int32, y: Int32, nWidth: Int32, nHeight: Int32) -> Unit >
```
绑定式事件 - 窗口已创建
<h3 id="prop-binddestroydeviceresources-option---bool-">prop bindDestroyDeviceResources: Option <() -> Bool ></h3>

```cj
public mut prop bindDestroyDeviceResources: Option <() -> Bool >
```
绑定式事件 - 销毁设备相关/渲染相关资源
<h3 id="prop-binddestroyed-option---unit-">prop bindDestroyed: Option <() -> Unit ></h3>

```cj
public mut prop bindDestroyed: Option <() -> Unit >
```
绑定式事件 - 窗口已销毁
<h3 id="prop-bindonpaint-option-wrect-rect---unit-">prop bindOnPaint: Option <(wRect: Rect) -> Unit ></h3>

```cj
public mut prop bindOnPaint: Option <(wRect: Rect) -> Unit >
```
绑定式事件 - 绘制
<h3 id="prop-bindrenderercreated-option-csfc-surface---unit-">prop bindRendererCreated: Option <(cSfc: Surface) -> Unit ></h3>

```cj
public mut prop bindRendererCreated: Option <(cSfc: Surface) -> Unit >
```
绑定式事件 - 渲染表面已创建
<h3 id="prop-bindrendererdestroyed-option---unit-">prop bindRendererDestroyed: Option <() -> Unit ></h3>

```cj
public mut prop bindRendererDestroyed: Option <() -> Unit >
```
绑定式事件 - 窗口渲染表面将释放
<h3 id="prop-bindwndproc-option-hwnd-rgfhwnd-umsg-uint32-wparam-uint64-lparam-int64---int64-">prop bindWndProc: Option <(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64) -> Int64 ></h3>

```cj
public mut prop bindWndProc: Option <(hwnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64) -> Int64 >
```
绑定式事件 - 窗口主过程函数
<h3 id="prop-hwnd-rgfhwnd">prop hWnd: RgfHwnd</h3>

```cj
public prop hWnd: RgfHwnd
```
窗口句柄
<h3 id="let-surface">let surface</h3>

```cj
public let surface: Surface = Surface()
```
窗口渲染表面
