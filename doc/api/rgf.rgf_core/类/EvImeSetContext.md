# 类
## class EvImeSetContext
```cj
public open class EvImeSetContext <: EvCore
```
输入法IME设置上下文 - 事件参数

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

### let active
```cj
public let active: Bool
```


### let flags
```cj
public let flags: UInt32
```


