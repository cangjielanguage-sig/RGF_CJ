# 接口

<h2 id="interface-IWinMethod">interface IWinMethod</h2>

窗口常用方法接口
- 代码

```cj
public interface IWinMethod
```
<h3 id="func-clientToScreenPoint">func clientToScreen(Point)</h3>

客户区转屏幕将当前客户区坐标转换为屏幕坐标
- 参数

|名称|类型|描述|
|---|---|---|
|point|Point|点|
- 返回

|描述|
|---|
|转换后点|
- 代码

```cj
func clientToScreen(point: Point): Point
```
<h3 id="func-enableBool">func enable(Bool)</h3>

设置窗口是否可用
- 参数

|名称|类型|描述|
|---|---|---|
|enable|Bool|是否可用|
- 代码

```cj
func enable(enable: Bool): Unit
```
<h3 id="func-getActiveWindow">func getActiveWindow()</h3>

获取当前激活的窗口句柄
- 返回

|描述|
|---|
|窗口句柄|
- 代码

```cj
func getActiveWindow(): RgfHwnd
```
<h3 id="func-getClientRect">func getClientRect()</h3>

获取客户区矩形
- 返回

|描述|
|---|
|Rect|
- 代码

```cj
func getClientRect(): Rect
```
<h3 id="func-getFocus">func getFocus()</h3>

获取当前持有焦点的窗口
- 返回

|描述|
|---|
|窗口句柄|
- 代码

```cj
func getFocus(): RgfHwnd
```
<h3 id="func-getNextFocusBool">func getNextFocus(Bool)</h3>

获取应该持有焦点的下一个窗口句柄
- 参数

|名称|类型|描述|
|---|---|---|
|previous|Bool|是否向前找|
- 返回

|描述|
|---|
|窗口句柄|
- 代码

```cj
func getNextFocus(previous: Bool): Option < RgfHwnd >
```
<h3 id="func-getParent">func getParent()</h3>

获取当前窗口的父窗口
- 返回

|描述|
|---|
|父窗口句柄|
- 代码

```cj
func getParent(): RgfHwnd
```
<h3 id="func-getWindowRect">func getWindowRect()</h3>

获取窗口矩形
- 返回

|描述|
|---|
|Rect|
- 代码

```cj
func getWindowRect(): Rect
```
<h3 id="func-hdcAcquire">func hdcAcquire()</h3>

获取窗口DC
- 返回

|描述|
|---|
|窗口DC|
- 代码

```cj
func hdcAcquire(): RgfHdc
```
<h3 id="func-hdcReleaseRgfHdc">func hdcRelease(RgfHdc)</h3>

释放窗口DC
- 参数

|名称|类型|描述|
|---|---|---|
|hdc|RgfHdc||
- 代码

```cj
func hdcRelease(hdc: RgfHdc): Int32
```
<h3 id="func-isChildWinCore">func isChild(WinCore)</h3>

判断当前窗口是否为指定窗口的子窗口
- 参数

|名称|类型|描述|
|---|---|---|
|parent|WinCore|父窗口核心类|
- 返回

|描述|
|---|
|是否为子窗口|
- 代码

```cj
func isChild(parent: WinCore): Bool
```
<h3 id="func-isChildIWinMethod">func isChild(IWinMethod)</h3>

判断当前窗口是否为指定窗口的子窗口
- 参数

|名称|类型|描述|
|---|---|---|
|parent|IWinMethod|父窗口接口|
- 返回

|描述|
|---|
|是否为子窗口|
- 代码

```cj
func isChild(parent: IWinMethod): Bool
```
<h3 id="func-isChildRgfHwnd">func isChild(RgfHwnd)</h3>

判断当前窗口是否为指定窗口的子窗口
- 参数

|名称|类型|描述|
|---|---|---|
|parent|RgfHwnd|父窗口句柄|
- 返回

|描述|
|---|
|是否为子窗口|
- 代码

```cj
func isChild(parent: RgfHwnd): Bool
```
<h3 id="func-isEnable">func isEnable()</h3>

获取窗口是否可用
- 返回

|描述|
|---|
|是否可用|
- 代码

```cj
func isEnable(): Bool
```
<h3 id="func-isShow">func isShow()</h3>

获取窗口是否显示
- 返回

|描述|
|---|
|是否显示|
- 代码

```cj
func isShow(): Bool
```
<h3 id="func-killTimerUInt64">func killTimer(UInt64)</h3>

销毁一个窗口时钟
- 参数

|名称|类型|描述|
|---|---|---|
|id|UInt64|时钟ID|
- 代码

```cj
func killTimer(id: UInt64): Bool
```
<h3 id="func-mouseCapture">func mouseCapture()</h3>

捕获鼠标
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func mouseCapture(): Bool
```
<h3 id="func-mouseHoverUInt32Bool">func mouseHover(UInt32,Bool)</h3>

设置监听鼠标悬停
- 参数

|名称|类型|描述|
|---|---|---|
|hoverTime|UInt32|悬停触发时间|
|noNClient|Bool|是否为非客户区|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func mouseHover(hoverTime: UInt32, noNClient: Bool): Bool
```
<h3 id="func-mouseLeaveBoolBool">func mouseLeave(Bool,Bool)</h3>

设置监听鼠标离开
- 参数

|名称|类型|描述|
|---|---|---|
|use|Bool|是否监听|
|noNClient|Bool|是否为非客户区|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func mouseLeave(use: Bool, noNClient: Bool): Bool
```
<h3 id="func-mouseRelease">func mouseRelease()</h3>

释放鼠标
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func mouseRelease(): Bool
```
<h3 id="func-moveInt32Int32Int32Int32">func move(Int32,Int32,Int32,Int32)</h3>

移动窗口
- 参数

|名称|类型|描述|
|---|---|---|
|x|Int32|左边|
|y|Int32|顶边|
|nWidth|Int32|宽度|
|nHeight|Int32|高度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func move(x: Int32, y: Int32, nWidth: Int32, nHeight: Int32): Bool
```
<h3 id="func-moveRect">func move(Rect)</h3>

移动窗口
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func move(rect: Rect): Bool
```
<h3 id="func-moveFRect">func move(FRect)</h3>

移动窗口
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func move(rect: FRect): Bool
```
<h3 id="func-screenToClientPoint">func screenToClient(Point)</h3>

屏幕转客户区将当前屏幕坐标转换为客户区坐标
- 参数

|名称|类型|描述|
|---|---|---|
|point|Point|点|
- 返回

|描述|
|---|
|转换后点|
- 代码

```cj
func screenToClient(point: Point): Point
```
<h3 id="func-setActiveWindow">func setActiveWindow()</h3>

设置窗口激活
- 返回

|描述|
|---|
|原激活窗口句柄|
- 代码

```cj
func setActiveWindow(): RgfHwnd
```
<h3 id="func-setFocus">func setFocus()</h3>

设置窗口获得焦点
- 返回

|描述|
|---|
|原持有焦点的窗口句柄|
- 代码

```cj
func setFocus(): RgfHwnd
```
<h3 id="func-setParentWinCore">func setParent(WinCore)</h3>

为窗口设置新父窗口
- 参数

|名称|类型|描述|
|---|---|---|
|parent|WinCore|父窗口类|
- 返回

|描述|
|---|
|原父窗口句柄，失败则为 0|
- 代码

```cj
func setParent(parent: WinCore): RgfHwnd
```
<h3 id="func-setParentIWinMethod">func setParent(IWinMethod)</h3>

为窗口设置新父窗口
- 参数

|名称|类型|描述|
|---|---|---|
|parent|IWinMethod|父窗口接口|
- 返回

|描述|
|---|
|原父窗口句柄，失败则为 0|
- 代码

```cj
func setParent(parent: IWinMethod): RgfHwnd
```
<h3 id="func-setParentRgfHwnd">func setParent(RgfHwnd)</h3>

为窗口设置新父窗口
- 参数

|名称|类型|描述|
|---|---|---|
|parent|RgfHwnd|父窗口句柄|
- 返回

|描述|
|---|
|原父窗口句柄，失败则为 0|
- 代码

```cj
func setParent(parent: RgfHwnd): RgfHwnd
```
<h3 id="func-setTimerUInt64UInt32OptionCFuncHWNDUINTUINT_PTRDWORD-Unit">func setTimer(UInt64,UInt32,Option<CFunc<(HWND,UINT,UINT_PTR,DWORD)->Unit>>)</h3>

创建一个窗口时钟
- 参数

|名称|类型|描述|
|---|---|---|
|id|UInt64|时钟ID|
|elapse|UInt32|时间间隔|
|lpTimerFunc|Option<CFunc<(HWND,UINT,UINT_PTR,DWORD)->Unit>>|回调函数|
- 代码

```cj
func setTimer(id: UInt64, elapse: UInt32, lpTimerFunc: Option < CFunc <(HWND, UINT, UINT_PTR, DWORD) -> Unit >>)
```
<h3 id="func-setWindowTopBool">func setWindowTop(Bool)</h3>

设置窗口置顶
- 参数

|名称|类型|描述|
|---|---|---|
|top|Bool|是否置顶|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
func setWindowTop(top: Bool): Bool
```
<h3 id="func-showBoolBool">func show(Bool,Bool)</h3>

设置窗口是否显示
- 参数

|名称|类型|描述|
|---|---|---|
|show|Bool|是否显示|
|activate|Bool|是否激活|
- 代码

```cj
func show(show: Bool, activate: Bool): Unit
```
<h3 id="prop-hWnd-RgfHwnd">prop hWnd: RgfHwnd</h3>

扩展实现 hWnd 时应该确保其中进行了窗口的有效性验证 例如：if(obj.gfState >= GFState.Created) 或 isCreated()
- 代码

```cj
prop hWnd: RgfHwnd
```
