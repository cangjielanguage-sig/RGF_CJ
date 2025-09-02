# 类
## class EvKey
```cj
public open class EvKey <: EvCore
```
触发键 - 事件参数

### func init\(UInt32\,UInt64\,Int64\)
```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

### let flags
```cj
public let flags: UInt32
```


### let key
```cj
public let key: EmKey
```


### let repeatCount
```cj
public let repeatCount: UInt32
```


