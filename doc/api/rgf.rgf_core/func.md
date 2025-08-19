# 函数

<h2 id="func-rscreatesystimercfunccpointerunituint8-unitcpointerunituint32uint32">func rsCreateSysTimer(CFunc<(CPointer<Unit>,UInt8)->Unit>,CPointer<Unit>,UInt32,UInt32)</h2>

```cj
public func rsCreateSysTimer(callback: CFunc <(CPointer < Unit >, UInt8) -> Unit >, parameter: CPointer < Unit >, dueTime: UInt32, period: UInt32): RgfTimer
```
设置一个定时器

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>凡是本函数创建的定时器，都需要销毁</div>
参数: 

|名称|类型|描述|
|---|---|---|
|callback|CFunc<(CPointer<Unit>,UInt8)->Unit>|回调的|
|parameter|CPointer<Unit>|回调函数的参数|
|dueTime|UInt32|首次执行等待时间|
|period|UInt32|每次间隔时间|

返回: 

- 成功返回定时器句柄
<h2 id="func-rsdestroycontextptr">func rsDestroy(ContextPtr)</h2>

```cj
public func rsDestroy(token: ContextPtr): Bool
```
RGF绘制库全局释放

参数: 

|名称|类型|描述|
|---|---|---|
|token|ContextPtr|RGF库全局上下文|

返回: 

- 是否成功释放
<h2 id="func-rsdestroysystimerrgftimer">func rsDestroySysTimer(RgfTimer)</h2>

```cj
public func rsDestroySysTimer(timer: RgfTimer): Unit
```
注销一个定时器

参数: 

|名称|类型|描述|
|---|---|---|
|timer|RgfTimer|定时器句柄|

<h2 id="func-rsgetcontext">func rsGetContext()</h2>

```cj
public func rsGetContext(): Option < Context >
```
获取全局上下文

返回: 

- Context
<h2 id="func-rsgetmonitorfrompointint32int32">func rsGetMonitorFromPoint(Int32,Int32)</h2>

```cj
public func rsGetMonitorFromPoint(x: Int32, y: Int32): Rect
```
获取点所在的显示器工作区宽高

参数: 

|名称|类型|描述|
|---|---|---|
|x|Int32|桌面坐标系下的X轴值|
|y|Int32||

返回: 

- Rect
<h2 id="func-rsgetmonitorfrompointpoint">func rsGetMonitorFromPoint(Point)</h2>

```cj
public func rsGetMonitorFromPoint(pos: Point): Rect
```
获取点所在的显示器工作区宽高

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point|位置|

返回: 

- Rect
<h2 id="func-rsgetmonitorfrompointfpoint">func rsGetMonitorFromPoint(FPoint)</h2>

```cj
public func rsGetMonitorFromPoint(pos: FPoint): Rect
```
获取点所在的显示器工作区宽高

参数: 

|名称|类型|描述|
|---|---|---|
|pos|FPoint|浮点位置|

返回: 

- Rect
<h2 id="func-rsinitialize">func rsInitialize()</h2>

```cj
public func rsInitialize(): ContextPtr
```
RGF绘制库全局初始化

返回: 

- Token RGF全局上下文本函数创建的上下文环境需要使用 rsDestroy() 方法释放
<h2 id="func-rsmain-unit-unitrunmode">func rsMain(()->Unit,()->Unit,RunMode)</h2>

```cj
public func rsMain(create:() -> Unit, destroy:() -> Unit, mode!: RunMode): Unit
```
RGF库主入口函数

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现</div>
参数: 

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
|destroy|()->Unit|用于释放窗口相关资源|
|mode|RunMode|主函数运行模式，默认阻塞当前线程；|

<h2 id="func-rsmain-unit">func rsMain(()->Unit)</h2>

```cj
@When[! debug]
public func rsMain(create:() -> Unit): Unit
```
RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现</div>
参数: 

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|

<h2 id="func-rsmain-unit-unit">func rsMain(()->Unit,()->Unit)</h2>

```cj
@When[! debug]
public func rsMain(create:() -> Unit, destroy:() -> Unit): Unit
```
RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现</div>
参数: 

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
|destroy|()->Unit|用于销毁窗口相关资源|

<h2 id="func-rsmain-unit">func rsMain(()->Unit)</h2>

```cj
@When[debug]
public func rsMain(create:() -> Unit): Unit
```
RGF库主入口函数(Debug：直接基于仓颉主线程)

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现</div>
参数: 

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|

<h2 id="func-rsmain-unit-unit">func rsMain(()->Unit,()->Unit)</h2>

```cj
@When[debug]
public func rsMain(create:() -> Unit, destroy:() -> Unit): Unit
```
RGF库主入口函数(Debug：直接基于仓颉主线程)

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现</div>
参数: 

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
|destroy|()->Unit|用于销毁窗口相关资源|

<h2 id="func-rsmodreftocurrdir">func rsModRefToCurrDir()</h2>

```cj
public func rsModRefToCurrDir(): Unit
```
模块当前路径配置本函数将当前程序的存储路径作为相对路径的起始点

<h2 id="func-rufinished">func ruFinished()</h2>

```cj
public func ruFinished(): Bool
```
判断RGF库是否执行完成

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数一般用于 rsMain mode 为 SysThreadAndAsyn 的情况下，用于检查并阻塞其它线程</div>
返回: 

- true 正在执行;false 执行完成
<h2 id="func-rufreecpointerunit">func ruFree(CPointer<Unit>)</h2>

```cj
public func ruFree(cPtr: CPointer < Unit >): Unit
```
释放宽字符串本函数用于释放 ruStrToWStr 函数申请的内存空间

参数: 

|名称|类型|描述|
|---|---|---|
|cPtr|CPointer<Unit>|宽字符串指针|

<h2 id="func-rulltoptrintnative">func ruLlToPtr(IntNative)</h2>

```cj
public func ruLlToPtr(ptrVal: IntNative): CPointer < Unit >
```
将有符号数值转换为C侧指针本函数用于明确指针地址值时，将地址恢复为指针（极少数情况下使用）

参数: 

|名称|类型|描述|
|---|---|---|
|ptrVal|IntNative|指针地址|

返回: 

- 指针
<h2 id="func-ruredefbitt1where-t1-littleendianorder-t1-ctypet2-littleendianorder-t2-ctype">func ruRedefBit(T1)where T1 <: LittleEndianOrder < T1 > & CTypeT2 <: LittleEndianOrder < T2 > & CType</h2>

```cj
public func ruRedefBit < T1, T2 >(v: T1): T2 where T1 <: LittleEndianOrder < T1 > & CType, T2 <: LittleEndianOrder < T2 > & CType
```
从内存比特层面重解释数据值(类似C++的联合体类型)

参数: 

|名称|类型|描述|
|---|---|---|
|v|T1||

返回: 

- T2 重新解释后的值
<h2 id="func-rusafecstructint64cpointert-rtwhere-t-ctype">func ruSafeCStruct(Int64,(CPointer<T>)->RT)where T <: CType</h2>

```cj
public func ruSafeCStruct < T, RT >(count: Int64, callback:(data: CPointer < T >) -> RT) where T <: CType
```
自动创建CType内存，并且自动释放

参数: 

|名称|类型|描述|
|---|---|---|
|count|Int64||
|callback|(CPointer<T>)->RT||

<h2 id="func-rustrtocstrstringlpwstr-t">func ruStrToCStr(String,(LPWSTR)->T)</h2>

```cj
public func ruStrToCStr < T >(str: String, callback:(cStr: LPWSTR) -> T)
```
字符串编码转换与自动释放

参数: 

|名称|类型|描述|
|---|---|---|
|str|String||
|callback|(LPWSTR)->T||

<h2 id="func-rustrtowstrstring">func ruStrToWStr(String)</h2>

```cj
public func ruStrToWStr(str: String): LPWSTR
```
将Cangjie字符串转换为C宽字符串(含编码转换)

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数创建的字符串需要使用  rgfReleaseWcharStr() 方法释放</div>
参数: 

|名称|类型|描述|
|---|---|---|
|str|String|仓颉字符串|

返回: 

- 宽字符串指针
<h2 id="func-rutohdcrgfhdc">func ruToHdc(RgfHdc)</h2>

```cj
public func ruToHdc(rgfHdc: RgfHdc): HDC
```
RgfHdc 转 Win HDC

参数: 

|名称|类型|描述|
|---|---|---|
|rgfHdc|RgfHdc||

返回: 

- windows HDC设备上下文
<h2 id="func-rutohwndrgfhwnd">func ruToHwnd(RgfHwnd)</h2>

```cj
public func ruToHwnd(rgfHwnd: RgfHwnd): HWND
```
RgfHwnd 转 Win Hwnd

参数: 

|名称|类型|描述|
|---|---|---|
|rgfHwnd|RgfHwnd|Rgf窗口句柄|

返回: 

- windows Hwnd窗口句柄
<h2 id="func-ruulltoptruintnative">func ruUllToPtr(UIntNative)</h2>

```cj
public func ruUllToPtr(ptrVal: UIntNative): CPointer < Unit >
```
将无符号数值转换为C侧指针本函数用于明确指针地址值时，将地址恢复为指针

参数: 

|名称|类型|描述|
|---|---|---|
|ptrVal|UIntNative|指针地址|

返回: 

- 指针
<h2 id="func-ruwstrtostrlpwstr">func ruWStrToStr(LPWSTR)</h2>

```cj
public func ruWStrToStr(str: LPWSTR): String
```
将C宽字符串转换为Cangjie字符串(含编码转换)

参数: 

|名称|类型|描述|
|---|---|---|
|str|LPWSTR|宽字符串指针|

返回: 

- 仓颉字符串
<h2 id="func-ruwstrlenlpwstr">func ruWStrlen(LPWSTR)</h2>

```cj
public func ruWStrlen(wcharPtr: LPWSTR): UInt32
```
获取C宽字符串长度

参数: 

|名称|类型|描述|
|---|---|---|
|wcharPtr|LPWSTR||

返回: 

- 字符串长度（宽字符数）
<h2 id="func-rwbatchmovearrayrgfhwndint32int32int32int32">func rwBatchMove(Array<(RgfHwnd,Int32,Int32,Int32,Int32)>)</h2>

```cj
public func rwBatchMove(batch: Array <(RgfHwnd, Int32, Int32, Int32, Int32) >): Bool
```
批量移动窗口

参数: 

|名称|类型|描述|
|---|---|---|
|batch|Array<(RgfHwnd,Int32,Int32,Int32,Int32)>|移动对象信息数组[0]:句柄;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度|

返回: 

- 返回是否成功
<h2 id="func-rwbatchmovearraywincoreint32int32int32int32">func rwBatchMove(Array<(WinCore,Int32,Int32,Int32,Int32)>)</h2>

```cj
public func rwBatchMove(batch: Array <(WinCore, Int32, Int32, Int32, Int32) >): Bool
```
批量移动窗口

参数: 

|名称|类型|描述|
|---|---|---|
|batch|Array<(WinCore,Int32,Int32,Int32,Int32)>|移动对象信息数组[0]:窗口类;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度|

返回: 

- 返回是否成功
<h2 id="func-rwbatchmovearrayiwinmethodint32int32int32int32">func rwBatchMove(Array<(IWinMethod,Int32,Int32,Int32,Int32)>)</h2>

```cj
public func rwBatchMove(batch: Array <(IWinMethod, Int32, Int32, Int32, Int32) >): Bool
```
批量移动窗口

参数: 

|名称|类型|描述|
|---|---|---|
|batch|Array<(IWinMethod,Int32,Int32,Int32,Int32)>|移动对象信息数组[0]:窗口接口;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度|

返回: 

- 返回是否成功
<h2 id="func-rwdefwindowprocrgfhwnduint32uint64int64">func rwDefWindowProc(RgfHwnd,UInt32,UInt64,Int64)</h2>

```cj
public func rwDefWindowProc(hWnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
DefWindowProc 包装函数

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|RgfHwnd||
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

<h2 id="func-rwgetrgfclassrgfhwnd">func rwGetRgfClass(RgfHwnd)</h2>

```cj
public func rwGetRgfClass(rgfHwnd: RgfHwnd): Option < WinCore >
```
通过句柄获取窗口类

参数: 

|名称|类型|描述|
|---|---|---|
|rgfHwnd|RgfHwnd|Rgf窗口句柄|

返回: 

- 对应句柄的窗口类
<h2 id="func-rwismainwinwincore">func rwIsMainWin(WinCore)</h2>

```cj
public func rwIsMainWin(rw: WinCore): Bool
```
判断窗口是否为主窗口

参数: 

|名称|类型|描述|
|---|---|---|
|rw|WinCore|窗口类|

返回: 

- 是否为主窗口
<h2 id="func-rwismainwinrgfhwnd">func rwIsMainWin(RgfHwnd)</h2>

```cj
public func rwIsMainWin(hWnd: RgfHwnd): Bool
```
判断窗口是否为主窗口

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|RgfHwnd|窗口句柄|

返回: 

- 是否为主窗口
<h2 id="func-rwismainwiniwinmethod">func rwIsMainWin(IWinMethod)</h2>

```cj
public func rwIsMainWin(rw: IWinMethod): Bool
```
判断窗口是否为主窗口

参数: 

|名称|类型|描述|
|---|---|---|
|rw|IWinMethod|窗口接口|

返回: 

- 是否为主窗口
<h2 id="func-rwregisterwincontextstringuint32int32">func rwRegister(WinContext,String,UInt32,Int32)</h2>

```cj
public func rwRegister(ctxt: WinContext, className: String, style: UInt32, hbrBackground!: Int32 = 5): Bool
```
RGF绘制库封装的窗口类注册方法

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>非本类注册的窗口类需要手动注入窗口过程函数，否则RGF窗口类无法捕获系统事件</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ctxt|WinContext||
|className|String|窗口类名|
|style|UInt32|窗口风格|
|hbrBackground|Int32|窗口背景画刷(默认NULL_BRUSH)|

<h2 id="func-rwunregisterwincontext">func rwUnregister(WinContext)</h2>

```cj
public func rwUnregister(ctxt: WinContext): Bool
```
RGF绘制库封装的窗口类注销方法

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>凡注册的窗口类都应该由本方法注销</div>
参数: 

|名称|类型|描述|
|---|---|---|
|ctxt|WinContext||

