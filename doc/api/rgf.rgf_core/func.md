# 函数

<h2 id="func-rsCreateSysTimerCFuncCPointerUnitUInt8-UnitCPointerUnitUInt32UInt32">func rsCreateSysTimer(CFunc<(CPointer<Unit>,UInt8)->Unit>,CPointer<Unit>,UInt32,UInt32)</h2>

设置一个定时器
> 凡是本函数创建的定时器，都需要销毁

- 参数

|名称|类型|描述|
|---|---|---|
|callback|CFunc<(CPointer<Unit>,UInt8)->Unit>|回调的|
|parameter|CPointer<Unit>|回调函数的参数|
|dueTime|UInt32|首次执行等待时间|
|period|UInt32|每次间隔时间|
- 返回

|描述|
|---|
|成功返回定时器句柄|
- 代码

```cj
public func rsCreateSysTimer(callback: CFunc <(CPointer < Unit >, UInt8) -> Unit >, parameter: CPointer < Unit >, dueTime: UInt32, period: UInt32): RgfTimer
```
<h2 id="func-rsDestroyContextPtr">func rsDestroy(ContextPtr)</h2>

RGF绘制库全局释放
- 参数

|名称|类型|描述|
|---|---|---|
|token|ContextPtr|RGF库全局上下文|
- 返回

|描述|
|---|
|是否成功释放|
- 代码

```cj
public func rsDestroy(token: ContextPtr): Bool
```
<h2 id="func-rsDestroySysTimerRgfTimer">func rsDestroySysTimer(RgfTimer)</h2>

注销一个定时器
- 参数

|名称|类型|描述|
|---|---|---|
|timer|RgfTimer|定时器句柄|
- 代码

```cj
public func rsDestroySysTimer(timer: RgfTimer): Unit
```
<h2 id="func-rsGetContext">func rsGetContext()</h2>

获取全局上下文
- 返回

|描述|
|---|
|Context|
- 代码

```cj
public func rsGetContext(): Option < Context >
```
<h2 id="func-rsGetMonitorFromPointInt32Int32">func rsGetMonitorFromPoint(Int32,Int32)</h2>

获取点所在的显示器工作区宽高
- 参数

|名称|类型|描述|
|---|---|---|
|x|Int32|桌面坐标系下的X轴值|
|y|Int32||
- 返回

|描述|
|---|
|Rect|
- 代码

```cj
public func rsGetMonitorFromPoint(x: Int32, y: Int32): Rect
```
<h2 id="func-rsGetMonitorFromPointPoint">func rsGetMonitorFromPoint(Point)</h2>

获取点所在的显示器工作区宽高
- 参数

|名称|类型|描述|
|---|---|---|
|pos|Point|位置|
- 返回

|描述|
|---|
|Rect|
- 代码

```cj
public func rsGetMonitorFromPoint(pos: Point): Rect
```
<h2 id="func-rsGetMonitorFromPointFPoint">func rsGetMonitorFromPoint(FPoint)</h2>

获取点所在的显示器工作区宽高
- 参数

|名称|类型|描述|
|---|---|---|
|pos|FPoint|浮点位置|
- 返回

|描述|
|---|
|Rect|
- 代码

```cj
public func rsGetMonitorFromPoint(pos: FPoint): Rect
```
<h2 id="func-rsInitialize">func rsInitialize()</h2>

RGF绘制库全局初始化
- 返回

|描述|
|---|
|Token RGF全局上下文本函数创建的上下文环境需要使用 rsDestroy() 方法释放|
- 代码

```cj
public func rsInitialize(): ContextPtr
```
<h2 id="func-rsMain-Unit-UnitRunMode">func rsMain(()->Unit,()->Unit,RunMode)</h2>

RGF库主入口函数
> 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现

- 参数

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
|destroy|()->Unit|用于释放窗口相关资源|
|mode|RunMode|主函数运行模式，默认阻塞当前线程；|
- 代码

```cj
public func rsMain(create:() -> Unit, destroy:() -> Unit, mode!: RunMode = RunMode.SysThreadAndWait): Unit
```
<h2 id="func-rsMain-Unit">func rsMain(()->Unit)</h2>

RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)
> 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现

- 参数

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
- 代码

```cj
@When[! debug]
public func rsMain(create:() -> Unit): Unit
```
<h2 id="func-rsMain-Unit-Unit">func rsMain(()->Unit,()->Unit)</h2>

RGF库主入口函数(Release：新建系统线程，并且异步不阻塞)
> 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现

- 参数

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
|destroy|()->Unit|用于销毁窗口相关资源|
- 代码

```cj
@When[! debug]
public func rsMain(create:() -> Unit, destroy:() -> Unit): Unit
```
<h2 id="func-rsMain-Unit">func rsMain(()->Unit)</h2>

RGF库主入口函数(Debug：直接基于仓颉主线程)
> 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现

- 参数

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
- 代码

```cj
@When[debug]
public func rsMain(create:() -> Unit): Unit
```
<h2 id="func-rsMain-Unit-Unit">func rsMain(()->Unit,()->Unit)</h2>

RGF库主入口函数(Debug：直接基于仓颉主线程)
> 本函数内部封装了Win的主要流程，若需要更高的自由度可参考此代码结构自行实现

- 参数

|名称|类型|描述|
|---|---|---|
|create|()->Unit|用于创建窗口相关资源|
|destroy|()->Unit|用于销毁窗口相关资源|
- 代码

```cj
@When[debug]
public func rsMain(create:() -> Unit, destroy:() -> Unit): Unit
```
<h2 id="func-rsModRefToCurrDir">func rsModRefToCurrDir()</h2>

模块当前路径配置本函数将当前程序的存储路径作为相对路径的起始点
- 代码

```cj
public func rsModRefToCurrDir(): Unit
```
<h2 id="func-ruFinished">func ruFinished()</h2>

判断RGF库是否执行完成
> 本函数一般用于 rsMain mode 为 SysThreadAndAsyn 的情况下，用于检查并阻塞其它线程

- 返回

|描述|
|---|
|true 正在执行;false 执行完成|
- 代码

```cj
public func ruFinished(): Bool
```
<h2 id="func-ruFreeCPointerUnit">func ruFree(CPointer<Unit>)</h2>

释放宽字符串本函数用于释放 ruStrToWStr 函数申请的内存空间
- 参数

|名称|类型|描述|
|---|---|---|
|cPtr|CPointer<Unit>|宽字符串指针|
- 代码

```cj
public func ruFree(cPtr: CPointer < Unit >): Unit
```
<h2 id="func-ruLlToPtrIntNative">func ruLlToPtr(IntNative)</h2>

将有符号数值转换为C侧指针本函数用于明确指针地址值时，将地址恢复为指针（极少数情况下使用）
- 参数

|名称|类型|描述|
|---|---|---|
|ptrVal|IntNative|指针地址|
- 返回

|描述|
|---|
|指针|
- 代码

```cj
public func ruLlToPtr(ptrVal: IntNative): CPointer < Unit >
```
<h2 id="func-ruRedefBitT1where-T1--LittleEndianOrder--T1---CTypeT2--LittleEndianOrder--T2---CType">func ruRedefBit(T1)where T1 <: LittleEndianOrder < T1 > & CTypeT2 <: LittleEndianOrder < T2 > & CType</h2>

从内存比特层面重解释数据值(类似C++的联合体类型)
- 参数

|名称|类型|描述|
|---|---|---|
|v|T1||
- 返回

|描述|
|---|
|T2 重新解释后的值|
- 代码

```cj
public func ruRedefBit < T1, T2 >(v: T1): T2 where T1 <: LittleEndianOrder < T1 > & CType, T2 <: LittleEndianOrder < T2 > & CType
```
<h2 id="func-ruSafeCStructInt64CPointerT-RTwhere-T--CType">func ruSafeCStruct(Int64,(CPointer<T>)->RT)where T <: CType</h2>

自动创建CType内存，并且自动释放
- 参数

|名称|类型|描述|
|---|---|---|
|count|Int64||
|callback|(CPointer<T>)->RT||
- 代码

```cj
public func ruSafeCStruct < T, RT >(count: Int64, callback:(data: CPointer < T >) -> RT) where T <: CType
```
<h2 id="func-ruStrToCStrStringLPWSTR-T">func ruStrToCStr(String,(LPWSTR)->T)</h2>

字符串编码转换与自动释放
- 参数

|名称|类型|描述|
|---|---|---|
|str|String||
|callback|(LPWSTR)->T||
- 代码

```cj
public func ruStrToCStr < T >(str: String, callback:(cStr: LPWSTR) -> T)
```
<h2 id="func-ruStrToWStrString">func ruStrToWStr(String)</h2>

将Cangjie字符串转换为C宽字符串(含编码转换)
> 本函数创建的字符串需要使用  rgfReleaseWcharStr() 方法释放

- 参数

|名称|类型|描述|
|---|---|---|
|str|String|仓颉字符串|
- 返回

|描述|
|---|
|宽字符串指针|
- 代码

```cj
public func ruStrToWStr(str: String): LPWSTR
```
<h2 id="func-ruToHdcRgfHdc">func ruToHdc(RgfHdc)</h2>

RgfHdc 转 Win HDC
- 参数

|名称|类型|描述|
|---|---|---|
|rgfHdc|RgfHdc||
- 返回

|描述|
|---|
|windows HDC设备上下文|
- 代码

```cj
public func ruToHdc(rgfHdc: RgfHdc): HDC
```
<h2 id="func-ruToHwndRgfHwnd">func ruToHwnd(RgfHwnd)</h2>

RgfHwnd 转 Win Hwnd
- 参数

|名称|类型|描述|
|---|---|---|
|rgfHwnd|RgfHwnd|Rgf窗口句柄|
- 返回

|描述|
|---|
|windows Hwnd窗口句柄|
- 代码

```cj
public func ruToHwnd(rgfHwnd: RgfHwnd): HWND
```
<h2 id="func-ruTweenFloat32Float32Float32Tween">func ruTween(Float32,Float32,Float32,Tween)</h2>

RGF缓动函数本函数用于将线性运动转为非线性运动
- 参数

|名称|类型|描述|
|---|---|---|
|percentage|Float32|百分比(0.~1.)|
|startValue|Float32|起始值|
|targetValue|Float32|目标值|
|curveType|Tween|缓动函数类型|
- 返回

|描述|
|---|
|指针|
- 代码

```cj
public func ruTween(percentage: Float32, startValue: Float32, targetValue: Float32, curveType: Tween): Float32
```
<h2 id="func-ruUllToPtrUIntNative">func ruUllToPtr(UIntNative)</h2>

将无符号数值转换为C侧指针本函数用于明确指针地址值时，将地址恢复为指针
- 参数

|名称|类型|描述|
|---|---|---|
|ptrVal|UIntNative|指针地址|
- 返回

|描述|
|---|
|指针|
- 代码

```cj
public func ruUllToPtr(ptrVal: UIntNative): CPointer < Unit >
```
<h2 id="func-ruWStrToStrLPWSTR">func ruWStrToStr(LPWSTR)</h2>

将C宽字符串转换为Cangjie字符串(含编码转换)
- 参数

|名称|类型|描述|
|---|---|---|
|str|LPWSTR|宽字符串指针|
- 返回

|描述|
|---|
|仓颉字符串|
- 代码

```cj
public func ruWStrToStr(str: LPWSTR): String
```
<h2 id="func-ruWStrlenLPWSTR">func ruWStrlen(LPWSTR)</h2>

获取C宽字符串长度
- 参数

|名称|类型|描述|
|---|---|---|
|wcharPtr|LPWSTR||
- 返回

|描述|
|---|
|字符串长度（宽字符数）|
- 代码

```cj
public func ruWStrlen(wcharPtr: LPWSTR): UInt32
```
<h2 id="func-rwBatchMoveArrayRgfHwndInt32Int32Int32Int32">func rwBatchMove(Array<(RgfHwnd,Int32,Int32,Int32,Int32)>)</h2>

批量移动窗口
- 参数

|名称|类型|描述|
|---|---|---|
|batch|Array<(RgfHwnd,Int32,Int32,Int32,Int32)>|移动对象信息数组[0]:句柄;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度|
- 返回

|描述|
|---|
|返回是否成功|
- 代码

```cj
public func rwBatchMove(batch: Array <(RgfHwnd, Int32, Int32, Int32, Int32) >): Bool
```
<h2 id="func-rwBatchMoveArrayWinCoreInt32Int32Int32Int32">func rwBatchMove(Array<(WinCore,Int32,Int32,Int32,Int32)>)</h2>

批量移动窗口
- 参数

|名称|类型|描述|
|---|---|---|
|batch|Array<(WinCore,Int32,Int32,Int32,Int32)>|移动对象信息数组[0]:窗口类;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度|
- 返回

|描述|
|---|
|返回是否成功|
- 代码

```cj
public func rwBatchMove(batch: Array <(WinCore, Int32, Int32, Int32, Int32) >): Bool
```
<h2 id="func-rwBatchMoveArrayIWinMethodInt32Int32Int32Int32">func rwBatchMove(Array<(IWinMethod,Int32,Int32,Int32,Int32)>)</h2>

批量移动窗口
- 参数

|名称|类型|描述|
|---|---|---|
|batch|Array<(IWinMethod,Int32,Int32,Int32,Int32)>|移动对象信息数组[0]:窗口接口;[1]X坐标;[2]Y坐标;[3]宽度;[4]高度|
- 返回

|描述|
|---|
|返回是否成功|
- 代码

```cj
public func rwBatchMove(batch: Array <(IWinMethod, Int32, Int32, Int32, Int32) >): Bool
```
<h2 id="func-rwDefWindowProcRgfHwndUInt32UInt64Int64">func rwDefWindowProc(RgfHwnd,UInt32,UInt64,Int64)</h2>

DefWindowProc 包装函数
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|RgfHwnd||
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public func rwDefWindowProc(hWnd: RgfHwnd, uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h2 id="func-rwGetRgfClassRgfHwnd">func rwGetRgfClass(RgfHwnd)</h2>

通过句柄获取窗口类
- 参数

|名称|类型|描述|
|---|---|---|
|rgfHwnd|RgfHwnd|Rgf窗口句柄|
- 返回

|描述|
|---|
|对应句柄的窗口类|
- 代码

```cj
public func rwGetRgfClass(rgfHwnd: RgfHwnd): Option < WinCore >
```
<h2 id="func-rwIsMainWinWinCore">func rwIsMainWin(WinCore)</h2>

判断窗口是否为主窗口
- 参数

|名称|类型|描述|
|---|---|---|
|rw|WinCore|窗口类|
- 返回

|描述|
|---|
|是否为主窗口|
- 代码

```cj
public func rwIsMainWin(rw: WinCore): Bool
```
<h2 id="func-rwIsMainWinRgfHwnd">func rwIsMainWin(RgfHwnd)</h2>

判断窗口是否为主窗口
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|RgfHwnd|窗口句柄|
- 返回

|描述|
|---|
|是否为主窗口|
- 代码

```cj
public func rwIsMainWin(hWnd: RgfHwnd): Bool
```
<h2 id="func-rwIsMainWinIWinMethod">func rwIsMainWin(IWinMethod)</h2>

判断窗口是否为主窗口
- 参数

|名称|类型|描述|
|---|---|---|
|rw|IWinMethod|窗口接口|
- 返回

|描述|
|---|
|是否为主窗口|
- 代码

```cj
public func rwIsMainWin(rw: IWinMethod): Bool
```
<h2 id="func-rwRegisterWinContextStringUInt32Int32">func rwRegister(WinContext,String,UInt32,Int32)</h2>

RGF绘制库封装的窗口类注册方法
> 非本类注册的窗口类需要手动注入窗口过程函数，否则RGF窗口类无法捕获系统事件

- 参数

|名称|类型|描述|
|---|---|---|
|ctxt|WinContext||
|className|String|窗口类名|
|style|UInt32|窗口风格|
|hbrBackground|Int32|窗口背景画刷(默认NULL_BRUSH)|
- 代码

```cj
public func rwRegister(ctxt: WinContext, className: String, style: UInt32, hbrBackground!: Int32 = 5): Bool
```
<h2 id="func-rwUnregisterWinContext">func rwUnregister(WinContext)</h2>

RGF绘制库封装的窗口类注销方法
> 凡注册的窗口类都应该由本方法注销

- 参数

|名称|类型|描述|
|---|---|---|
|ctxt|WinContext||
- 代码

```cj
public func rwUnregister(ctxt: WinContext): Bool
```
