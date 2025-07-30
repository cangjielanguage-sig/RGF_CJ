# 类

<h2 id="class-WinException">class WinException</h2>

Win异常类本异常为系统相关异常
- 代码

```cj
public open class WinException <: Exception
```
<h3 id="func-getClassName">func getClassName()</h3>

获取类名
- 返回

|描述|
|---|
|"WinException"|
- 代码

```cj
public open override func getClassName(): String
```
<h3 id="func-getErrorCode">func getErrorCode()</h3>

获取错误码
- 返回

|描述|
|---|
|错误码 (同 wGetLastError)|
- 代码

```cj
public open func getErrorCode(): UInt32
```
<h3 id="func-initUInt32">func init(UInt32)</h3>

创建异常
- 参数

|名称|类型|描述|
|---|---|---|
|winErrorCode|UInt32|Win错误代码|
- 代码

```cj
public init(winErrorCode: UInt32)
```
