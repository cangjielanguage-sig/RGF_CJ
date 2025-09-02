# 类
## class EvInputLangChange
```cj
public open class EvInputLangChange <: EvCore
```
输入语言变更 - 事件参数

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

### let charSet
```cj
public let charSet: UInt32
```


### let devHandle
```cj
public let devHandle: UInt16
```


### let primaryLangId
```cj
public let primaryLangId: UInt16
```


### let subLangId
```cj
public let subLangId: UInt16
```


