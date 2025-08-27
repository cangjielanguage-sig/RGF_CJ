# 变量与常量

<h2 id="const-rgferrorarrlenoverflow">const rgfErrorArrLenOverflow</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorArrLenOverflow: String = "\n[RGF]>> Maximum limit for array length overflow!"
```
数组长度超出最大限额！
<h2 id="const-rgferrorarrlenoverflow">const rgfErrorArrLenOverflow</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorArrLenOverflow: String = "\n[RGF]>> 数组长度超出最大限额！"
```
数组长度超出最大限额！
<h2 id="const-rgferrorcpluapluaobjnotexist">const rgfErrorCpluapluaObjNotExist</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorCpluapluaObjNotExist: String = "\n[RGF]>> The underlying object is either not initialized or has already been released!"
```
底层对象未初始化或已经释放！
<h2 id="const-rgferrorcpluapluaobjnotexist">const rgfErrorCpluapluaObjNotExist</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorCpluapluaObjNotExist: String = "\n[RGF]>> 底层对象未初始化或已经释放！"
```
底层对象未初始化或已经释放！
<h2 id="const-rgferrormainuithreadinited">const rgfErrorMainUiThreadinited</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorMainUiThreadinited: String = "\n[RGF]>> The main UI thread of 'RGF' has been initialized!"
```
“RGF”的主UI线程已被初始化！
<h2 id="const-rgferrormainuithreadinited">const rgfErrorMainUiThreadinited</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorMainUiThreadinited: String = "\n[RGF]>> “RGF”的主UI线程已被初始化！"
```
“RGF”的主UI线程已被初始化！
<h2 id="const-rgferrorwinuncreated">const rgfErrorWinUncreated</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorWinUncreated: String = "\n[RGF]>> Accessing uncreated window classes!"
```
访问未创建的窗口类！
<h2 id="const-rgferrorwinuncreated">const rgfErrorWinUncreated</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorWinUncreated: String = "\n[RGF]>> 访问未创建的窗口类！"
```
访问未创建的窗口类！
<h2 id="const-rgferrorwindowsapi">const rgfErrorWindowsApi</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfErrorWindowsApi: String = "\n[RGF]>> Windows API encountered an error! Error code: "
```
Windows Api 出现错误！错误码：
<h2 id="const-rgferrorwindowsapi">const rgfErrorWindowsApi</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfErrorWindowsApi: String = "\n[RGF]>> Windows Api 出现错误！错误码: "
```
Windows Api 出现错误！错误码：
<h2 id="const-rgfmessagenote">const rgfMessageNote</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfMessageNote: String = "\n[RGF]>> (This is a 'debug exe' message and does not affect 'release exe' execution!)"
```
这是一条'调试程序'消息，不影响'正式程序'执行！
<h2 id="const-rgfmessagenote">const rgfMessageNote</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfMessageNote: String = "\n[RGF]>> (这是一条'调试程序'消息，不影响'正式程序'执行！)"
```
这是一条'调试程序'消息，不影响'正式程序'执行！
<h2 id="const-rgfnegativereinter">const rgfNegativeReinter</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfNegativeReinter: String = "\n We are currently conducting a numerical reinterpretation related to negative values!"
```
当前正在进行负值相关的数值重解释！
<h2 id="const-rgfnegativereinter">const rgfNegativeReinter</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfNegativeReinter: String = "\n 当前正在进行负值相关的数值重解释！"
```
当前正在进行负值相关的数值重解释！
<h2 id="const-rgfwarnvalidrdobj">const rgfWarnValidRdObj</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWarnValidRdObj: String = "\n When rendering asynchronously, please ensure the class instance is validated!"
```
异步调用渲染时，请对类实例进行有效性验证！
<h2 id="const-rgfwarnvalidrdobj">const rgfWarnValidRdObj</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfWarnValidRdObj: String = "\n 异步调用渲染时，请对类实例进行有效性验证！"
```
异步调用渲染时，请对类实例进行有效性验证！
<h2 id="const-rgfwarningnote">const rgfWarningNote</h2>

```cj
@When[RGF_LANG == "en" || RGF_LANG != "zh-cn"]
public const rgfWarningNote: String = "\n[RGF]>> (This is a 'debug exe' warning message and does not affect 'release exe' execution!)"
```
这是一条'调试程序'告警消息，不影响'正式程序'执行！
<h2 id="const-rgfwarningnote">const rgfWarningNote</h2>

```cj
@When[RGF_LANG == "zh-cn"]
public const rgfWarningNote: String = "\n[RGF]>> (这是一条'调试程序'告警消息，不影响'正式程序'执行！)"
```
这是一条'调试程序'告警消息，不影响'正式程序'执行！
