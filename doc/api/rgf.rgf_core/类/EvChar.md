# 类
## class EvChar
```cj
public open class EvChar <: EvCore
```
输入字符 - 事件参数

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

### let char
```cj
public let char: UInt32
```


### let flags
```cj
public let flags: UInt32
```


### let repeatCount
```cj
public let repeatCount: UInt32
```


