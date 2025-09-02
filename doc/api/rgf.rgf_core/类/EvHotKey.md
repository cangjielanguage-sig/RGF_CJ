# 类
## class EvHotKey
```cj
public open class EvHotKey <: EvCore
```
热键触发 - 事件参数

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

### let hotKeyId
```cj
public let hotKeyId: EmHotKeyId
```


### let keyFlags
```cj
public let keyFlags: UInt32
```


### let key
```cj
public let key: EmKey
```


