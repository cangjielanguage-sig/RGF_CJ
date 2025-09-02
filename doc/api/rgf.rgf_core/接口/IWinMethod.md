# 接口
## interface IWinMethod
```cj
public interface IWinMethod
```
窗口常用方法接口

### func clientToScreen\(Point\)
```cj
func clientToScreen(point: Point): Point
```
客户区转屏幕
将当前客户区坐标转换为屏幕坐标

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|点|

返回: 

- 转换后点

异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

### func enable\(Bool\)
```cj
func enable(enable: Bool): Unit
```
设置窗口是否可用

参数: 

|名称|类型|描述|
|---|---|---|
|enable|Bool|是否可用|

异常: 

- 若请求时窗口未创建，则抛出异常 

### func getActiveWindow\(\)
```cj
func getActiveWindow(): RgfHwnd
```
获取当前激活的窗口句柄

返回: 

- 窗口句柄

### func getClientRect\(\)
```cj
func getClientRect(): Rect
```
获取客户区矩形

返回: 

- Rect

异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

### func getFocus\(\)
```cj
func getFocus(): RgfHwnd
```
获取当前持有焦点的窗口

返回: 

- 窗口句柄

异常: 

- 若请求时窗口未创建，则抛出异常 

### func getNextFocus\(Bool\)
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

- 若请求时窗口未创建，则抛出异常 

### func getParent\(\)
```cj
func getParent(): RgfHwnd
```
获取当前窗口的父窗口

返回: 

- 父窗口句柄

异常: 

- 若请求时窗口未创建，则抛出异常 

### func getWindowRect\(\)
```cj
func getWindowRect(): Rect
```
获取窗口矩形

返回: 

- Rect

异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

### func hdcAcquire\(\)
```cj
func hdcAcquire(): RgfHdc
```
获取窗口DC

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>凡是获取的窗口DC都一定要通过 hdcRelease 释放</p>

返回: 

- 窗口DC

异常: 

- 若请求时窗口未创建，则抛出异常 

### func hdcRelease\(RgfHdc\)
```cj
func hdcRelease(hdc: RgfHdc): Int32
```
释放窗口DC

参数: 

|名称|类型|描述|
|---|---|---|
|hdc|RgfHdc||

异常: 

- 若请求时窗口未创建，则抛出异常 

### func isChild\(WinCore\)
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

- 若请求时窗口或父窗口未创建，则抛出异常 

### func isChild\(IWinMethod\)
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

- 若请求时窗口或父窗口未创建，则抛出异常 

### func isChild\(RgfHwnd\)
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

- 若请求时窗口或父窗口未创建，则抛出异常 

### func isEnable\(\)
```cj
func isEnable(): Bool
```
获取窗口是否可用

返回: 

- 是否可用

异常: 

- 若请求时窗口未创建，则抛出异常 

### func isShow\(\)
```cj
func isShow(): Bool
```
获取窗口是否显示

返回: 

- 是否显示

异常: 

- 若请求时窗口未创建，则抛出异常 

### func killTimer\(UInt64\)
```cj
func killTimer(id: UInt64): Bool
```
销毁一个窗口时钟

参数: 

|名称|类型|描述|
|---|---|---|
|id|UInt64|时钟ID|

异常: 

- 若请求时窗口未创建，则抛出异常 

### func mouseCapture\(\)
```cj
func mouseCapture(): Bool
```
捕获鼠标

返回: 

- 是否成功

异常: 

- 若请求时窗口未创建，则抛出异常 

### func mouseHover\(UInt32\,Bool\)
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

- 若请求时窗口未创建，则抛出异常 

### func mouseLeave\(Bool\,Bool\)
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

- 若请求时窗口未创建，则抛出异常 

### func mouseRelease\(\)
```cj
func mouseRelease(): Bool
```
释放鼠标

返回: 

- 是否成功

异常: 

- 若请求时窗口未创建，则抛出异常 

### func move\(Int32\,Int32\,Int32\,Int32\)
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

- 若请求时窗口未创建，则抛出异常 

### func move\(Rect\)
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

- 若请求时窗口未创建，则抛出异常 

### func move\(FRect\)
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

- 若请求时窗口未创建，则抛出异常 

### func screenToClient\(Point\)
```cj
func screenToClient(point: Point): Point
```
屏幕转客户区
将当前屏幕坐标转换为客户区坐标

参数: 

|名称|类型|描述|
|---|---|---|
|point|Point|点|

返回: 

- 转换后点

异常: 

- 若请求时窗口未创建，则抛出异常；若底层Windows api出现预期外结果，则抛出异常

### func setActiveWindow\(\)
```cj
func setActiveWindow(): RgfHwnd
```
设置窗口激活

返回: 

- 原激活窗口句柄

异常: 

- 若请求时窗口未创建，则抛出异常 

### func setFocus\(\)
```cj
func setFocus(): RgfHwnd
```
设置窗口获得焦点

返回: 

- 原持有焦点的窗口句柄

异常: 

- 若请求时窗口未创建，则抛出异常 

### func setParent\(WinCore\)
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

- 若请求时窗口或父窗口未创建，则抛出异常 

### func setParent\(IWinMethod\)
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

- 若请求时窗口或父窗口未创建，则抛出异常 

### func setParent\(RgfHwnd\)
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

- 若请求时窗口或父窗口未创建，则抛出异常 

### func setTimer\(UInt64\,UInt32\,Option\<CFunc\<\(HWND\,UINT\,UINT\_PTR\,DWORD\)\-\>Unit\>\>\)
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

- 若请求时窗口未创建，则抛出异常 

### func setWindowTop\(Bool\)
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

- 若请求时窗口未创建，则抛出异常 

### func show\(UInt32\)
```cj
func show(cmd: UInt32): Unit
```
设置窗口是否显示

参数: 

|名称|类型|描述|
|---|---|---|
|cmd|UInt32|显示窗口命令|

异常: 

- 若请求时窗口未创建，则抛出异常 

### prop hWnd\: RgfHwnd
```cj
prop hWnd: RgfHwnd
```
扩展实现 hWnd 时应该确保其中进行了窗口的有效性验证 例如：if(obj.gfState >= GFState.Created) 或 isCreated()

