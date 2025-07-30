# 变量与常量

<h2 id="const-rgfErrorArrLenOverflow">const rgfErrorArrLenOverflow</h2>

数组长度超出最大限额！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorArrLenOverflow: String = "\n[RGF]>> Maximum limit for array length overflow!"
```
<h2 id="const-rgfErrorArrLenOverflow">const rgfErrorArrLenOverflow</h2>

数组长度超出最大限额！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorArrLenOverflow: String = "\n[RGF]>> 数组长度超出最大限额！"
```
<h2 id="const-rgfErrorCpluapluaObjNotExist">const rgfErrorCpluapluaObjNotExist</h2>

底层对象未初始化或已经释放！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorCpluapluaObjNotExist: String = "\n[RGF]>> The underlying object is either not initialized or has already been released!"
```
<h2 id="const-rgfErrorCpluapluaObjNotExist">const rgfErrorCpluapluaObjNotExist</h2>

底层对象未初始化或已经释放！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorCpluapluaObjNotExist: String = "\n[RGF]>> 底层对象未初始化或已经释放！"
```
<h2 id="const-rgfErrorMainUiThreadinited">const rgfErrorMainUiThreadinited</h2>

“RGF”的主UI线程已被初始化！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorMainUiThreadinited: String = "\n[RGF]>> The main UI thread of 'RGF' has been initialized!"
```
<h2 id="const-rgfErrorMainUiThreadinited">const rgfErrorMainUiThreadinited</h2>

“RGF”的主UI线程已被初始化！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorMainUiThreadinited: String = "\n[RGF]>> “RGF”的主UI线程已被初始化！"
```
<h2 id="const-rgfErrorWinUncreated">const rgfErrorWinUncreated</h2>

访问未创建的窗口类！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorWinUncreated: String = "\n[RGF]>> Accessing uncreated window classes!"
```
<h2 id="const-rgfErrorWinUncreated">const rgfErrorWinUncreated</h2>

访问未创建的窗口类！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorWinUncreated: String = "\n[RGF]>> 访问未创建的窗口类！"
```
<h2 id="const-rgfErrorWindowsApi">const rgfErrorWindowsApi</h2>

Windows Api 出现错误！错误码：
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorWindowsApi: String = "\n[RGF]>> Windows API encountered an error! Error code: "
```
<h2 id="const-rgfErrorWindowsApi">const rgfErrorWindowsApi</h2>

Windows Api 出现错误！错误码：
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorWindowsApi: String = "\n[RGF]>> Windows Api 出现错误！错误码: "
```
<h2 id="const-rgfMessageNote">const rgfMessageNote</h2>

这是一条'调试程序'消息，不影响'正式程序'执行！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfMessageNote: String = "\n[RGF]>> (This is a 'debug exe' message and does not affect 'release exe' execution!)"
```
<h2 id="const-rgfMessageNote">const rgfMessageNote</h2>

这是一条'调试程序'消息，不影响'正式程序'执行！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfMessageNote: String = "\n[RGF]>> (这是一条'调试程序'消息，不影响'正式程序'执行！)"
```
<h2 id="const-rgfNegativeReinter">const rgfNegativeReinter</h2>

当前正在进行负值相关的数值重解释！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfNegativeReinter: String = "\n We are currently conducting a numerical reinterpretation related to negative values!"
```
<h2 id="const-rgfNegativeReinter">const rgfNegativeReinter</h2>

当前正在进行负值相关的数值重解释！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfNegativeReinter: String = "\n 当前正在进行负值相关的数值重解释！"
```
<h2 id="const-rgfWarnValidRdObj">const rgfWarnValidRdObj</h2>

异步调用渲染时，请对类实例进行有效性验证！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWarnValidRdObj: String = "\n When rendering asynchronously, please ensure the class instance is validated!"
```
<h2 id="const-rgfWarnValidRdObj">const rgfWarnValidRdObj</h2>

异步调用渲染时，请对类实例进行有效性验证！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfWarnValidRdObj: String = "\n 异步调用渲染时，请对类实例进行有效性验证！"
```
<h2 id="const-rgfWarningNote">const rgfWarningNote</h2>

这是一条'调试程序'告警消息，不影响'正式程序'执行！
- 代码

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWarningNote: String = "\n[RGF]>> (This is a 'debug exe' warning message and does not affect 'release exe' execution!)"
```
<h2 id="const-rgfWarningNote">const rgfWarningNote</h2>

这是一条'调试程序'告警消息，不影响'正式程序'执行！
- 代码

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfWarningNote: String = "\n[RGF]>> (这是一条'调试程序'告警消息，不影响'正式程序'执行！)"
```
