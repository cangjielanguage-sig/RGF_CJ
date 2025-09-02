# 类
## class WinException
```cj
public open class WinException <: Exception
```
Win异常类（本异常为系统相关异常）

### func getClassName\(\)
```cj
public open override func getClassName(): String
```
获取类名

返回: 

- "WinException"

### func getErrorCode\(\)
```cj
public open func getErrorCode(): UInt32
```
获取错误码

返回: 

- 错误码 (同 wGetLastError)

### func init\(UInt32\)
```cj
public init(winErrorCode: UInt32)
```
创建异常

参数: 

|名称|类型|描述|
|---|---|---|
|winErrorCode|UInt32|Win错误代码|

