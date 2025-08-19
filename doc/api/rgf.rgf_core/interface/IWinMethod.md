# 接口

<h2 id="interface-iwinmethod">interface IWinMethod</h2>

```cj
public interface IWinMethod
```
窗口常用方法接口
<h3 id="func-clienttoscreenpoint">func clientToScreen(Point)</h3>

```cj
func clientToScreen(point: Point): Point
```
客户区转屏幕将当前客户区坐标转换为屏幕坐标

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|点|

返回: 

- 转换后点
异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

<h3 id="func-enablebool">func enable(Bool)</h3>

```cj
func enable(enable: Bool): Unit
```
设置窗口是否可用

参数: 

|名称|类型|描述|
|---|---|---|
|enable|Bool|是否可用|

异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-getactivewindow">func getActiveWindow()</h3>

```cj
func getActiveWindow(): RgfHwnd
```
获取当前激活的窗口句柄

返回: 

- 窗口句柄
<h3 id="func-getclientrect">func getClientRect()</h3>

```cj
func getClientRect(): Rect
```
获取客户区矩形

返回: 

- Rect
异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

<h3 id="func-getfocus">func getFocus()</h3>

```cj
func getFocus(): RgfHwnd
```
获取当前持有焦点的窗口

返回: 

- 窗口句柄
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-getnextfocusbool">func getNextFocus(Bool)</h3>

```cj
func getNextFocus(previous: Bool): Option < RgfHwnd >
```
获取应该持有焦点的下一个窗口句柄

参数: 

|名称|类型|描述|
|---|---|---|
|previous|Bool|是否向前找|

返回: 

- 窗口句柄
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-getparent">func getParent()</h3>

```cj
func getParent(): RgfHwnd
```
获取当前窗口的父窗口

返回: 

- 父窗口句柄
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-getwindowrect">func getWindowRect()</h3>

```cj
func getWindowRect(): Rect
```
获取窗口矩形

返回: 

- Rect
异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

<h3 id="func-hdcacquire">func hdcAcquire()</h3>

```cj
func hdcAcquire(): RgfHdc
```
获取窗口DC

<div style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>凡是获取的窗口DC都一定要通过 hdcRelease 释放</div>
返回: 

- 窗口DC
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-hdcreleasergfhdc">func hdcRelease(RgfHdc)</h3>

```cj
func hdcRelease(hdc: RgfHdc): Int32
```
释放窗口DC

参数: 

|名称|类型|描述|
|---|---|---|
|hdc|RgfHdc||

异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-ischildwincore">func isChild(WinCore)</h3>

```cj
func isChild(parent: WinCore): Bool
```
判断当前窗口是否为指定窗口的子窗口

参数: 

|名称|类型|描述|
|---|---|---|
|parent|WinCore|父窗口核心类|

返回: 

- 是否为子窗口
异常: 

-  若请求时窗口或父窗口未创建，则抛出异常 

<h3 id="func-ischildiwinmethod">func isChild(IWinMethod)</h3>

```cj
func isChild(parent: IWinMethod): Bool
```
判断当前窗口是否为指定窗口的子窗口

参数: 

|名称|类型|描述|
|---|---|---|
|parent|IWinMethod|父窗口接口|

返回: 

- 是否为子窗口
异常: 

-  若请求时窗口或父窗口未创建，则抛出异常 

<h3 id="func-ischildrgfhwnd">func isChild(RgfHwnd)</h3>

```cj
func isChild(parent: RgfHwnd): Bool
```
判断当前窗口是否为指定窗口的子窗口

参数: 

|名称|类型|描述|
|---|---|---|
|parent|RgfHwnd|父窗口句柄|

返回: 

- 是否为子窗口
异常: 

-  若请求时窗口或父窗口未创建，则抛出异常 

<h3 id="func-isenable">func isEnable()</h3>

```cj
func isEnable(): Bool
```
获取窗口是否可用

返回: 

- 是否可用
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-isshow">func isShow()</h3>

```cj
func isShow(): Bool
```
获取窗口是否显示

返回: 

- 是否显示
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-killtimeruint64">func killTimer(UInt64)</h3>

```cj
func killTimer(id: UInt64): Bool
```
销毁一个窗口时钟

参数: 

|名称|类型|描述|
|---|---|---|
|id|UInt64|时钟ID|

异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-mousecapture">func mouseCapture()</h3>

```cj
func mouseCapture(): Bool
```
捕获鼠标

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-mousehoveruint32bool">func mouseHover(UInt32,Bool)</h3>

```cj
func mouseHover(hoverTime: UInt32, noNClient: Bool): Bool
```
设置监听鼠标悬停

参数: 

|名称|类型|描述|
|---|---|---|
|hoverTime|UInt32|悬停触发时间|
|noNClient|Bool|是否为非客户区|

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-mouseleaveboolbool">func mouseLeave(Bool,Bool)</h3>

```cj
func mouseLeave(use: Bool, noNClient: Bool): Bool
```
设置监听鼠标离开

参数: 

|名称|类型|描述|
|---|---|---|
|use|Bool|是否监听|
|noNClient|Bool|是否为非客户区|

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-mouserelease">func mouseRelease()</h3>

```cj
func mouseRelease(): Bool
```
释放鼠标

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-moveint32int32int32int32">func move(Int32,Int32,Int32,Int32)</h3>

```cj
func move(x: Int32, y: Int32, nWidth: Int32, nHeight: Int32): Bool
```
移动窗口

参数: 

|名称|类型|描述|
|---|---|---|
|x|Int32|左边|
|y|Int32|顶边|
|nWidth|Int32|宽度|
|nHeight|Int32|高度|

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-moverect">func move(Rect)</h3>

```cj
func move(rect: Rect): Bool
```
移动窗口

参数: 

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-movefrect">func move(FRect)</h3>

```cj
func move(rect: FRect): Bool
```
移动窗口

参数: 

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-screentoclientpoint">func screenToClient(Point)</h3>

```cj
func screenToClient(point: Point): Point
```
屏幕转客户区将当前屏幕坐标转换为客户区坐标

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|点|

返回: 

- 转换后点
异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

<h3 id="func-setactivewindow">func setActiveWindow()</h3>

```cj
func setActiveWindow(): RgfHwnd
```
设置窗口激活

返回: 

- 原激活窗口句柄
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-setfocus">func setFocus()</h3>

```cj
func setFocus(): RgfHwnd
```
设置窗口获得焦点

返回: 

- 原持有焦点的窗口句柄
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-setparentwincore">func setParent(WinCore)</h3>

```cj
func setParent(parent: WinCore): RgfHwnd
```
为窗口设置新父窗口

参数: 

|名称|类型|描述|
|---|---|---|
|parent|WinCore|父窗口类|

返回: 

- 原父窗口句柄，失败则为 0
异常: 

-  若请求时窗口或父窗口未创建，则抛出异常 

<h3 id="func-setparentiwinmethod">func setParent(IWinMethod)</h3>

```cj
func setParent(parent: IWinMethod): RgfHwnd
```
为窗口设置新父窗口

参数: 

|名称|类型|描述|
|---|---|---|
|parent|IWinMethod|父窗口接口|

返回: 

- 原父窗口句柄，失败则为 0
异常: 

-  若请求时窗口或父窗口未创建，则抛出异常 

<h3 id="func-setparentrgfhwnd">func setParent(RgfHwnd)</h3>

```cj
func setParent(parent: RgfHwnd): RgfHwnd
```
为窗口设置新父窗口

参数: 

|名称|类型|描述|
|---|---|---|
|parent|RgfHwnd|父窗口句柄|

返回: 

- 原父窗口句柄，失败则为 0
异常: 

-  若请求时窗口或父窗口未创建，则抛出异常 

<h3 id="func-settimeruint64uint32optioncfunchwnduintuint_ptrdword-unit">func setTimer(UInt64,UInt32,Option<CFunc<(HWND,UINT,UINT_PTR,DWORD)->Unit>>)</h3>

```cj
func setTimer(id: UInt64, elapse: UInt32, lpTimerFunc: Option < CFunc <(HWND, UINT, UINT_PTR, DWORD) -> Unit >>)
```
创建一个窗口时钟

参数: 

|名称|类型|描述|
|---|---|---|
|id|UInt64|时钟ID|
|elapse|UInt32|时间间隔|
|lpTimerFunc|Option<CFunc<(HWND,UINT,UINT_PTR,DWORD)->Unit>>|回调函数|

异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-setwindowtopbool">func setWindowTop(Bool)</h3>

```cj
func setWindowTop(top: Bool): Bool
```
设置窗口置顶

参数: 

|名称|类型|描述|
|---|---|---|
|top|Bool|是否置顶|

返回: 

- 是否成功
异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="func-showuint32">func show(UInt32)</h3>

```cj
func show(cmd: UInt32): Unit
```
设置窗口是否显示

参数: 

|名称|类型|描述|
|---|---|---|
|cmd|UInt32|显示窗口命令|

异常: 

-  若请求时窗口未创建，则抛出异常 

<h3 id="prop-hwnd-rgfhwnd">prop hWnd: RgfHwnd</h3>

```cj
prop hWnd: RgfHwnd
```
扩展实现 hWnd 时应该确保其中进行了窗口的有效性验证 例如：if(obj.gfState >= GFState.Created) 或 isCreated()
