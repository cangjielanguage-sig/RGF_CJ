# 类
## class EvImeSelect
```cj
public open class EvImeSelect <: EvCore
```
输入法IME选择 - 事件参数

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

### let handle
```cj
public let handle: CPointer < Unit >
```


### let select
```cj
public let select: Bool
```


