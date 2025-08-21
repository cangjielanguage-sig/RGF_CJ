# 类

<h2 id="class-winexception">class WinException</h2>

```cj
public open class WinException <: Exception
```
Win异常类（本异常为系统相关异常）
<h3 id="func-getclassname">func getClassName()</h3>

```cj
public open override func getClassName(): String
```
获取类名

返回: 

- "WinException"

<h3 id="func-geterrorcode">func getErrorCode()</h3>

```cj
public open func getErrorCode(): UInt32
```
获取错误码

返回: 

- 错误码 (同 wGetLastError)

<h3 id="func-inituint32">func init(UInt32)</h3>

```cj
public init(winErrorCode: UInt32)
```
创建异常

参数: 

|名称|类型|描述|
|---|---|---|
|winErrorCode|UInt32|Win错误代码|

