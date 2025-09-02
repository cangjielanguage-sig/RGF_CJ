# 类
## class EvGetDlgCode
```cj
public open class EvGetDlgCode <: EvCore
```
特殊键代码处理 - 事件参数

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

### func postProcess\(\)
```cj
public func postProcess()
```


### let key
```cj
public let key: EmKey
```


### var msg
```cj
public var msg: Option < EvGetDlgCodeSubStruct >= Option < EvGetDlgCodeSubStruct >.None
```


