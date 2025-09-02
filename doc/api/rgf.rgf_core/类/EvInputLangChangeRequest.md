# 类
## class EvInputLangChangeRequest
```cj
public open class EvInputLangChangeRequest <: EvCore
```
输入语言变更请求 - 事件参数

### func init\(UInt64\,Int64\)
```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let flags
```cj
public let flags: UInt32
```


### let localeId
```cj
public let localeId: UInt32
```


