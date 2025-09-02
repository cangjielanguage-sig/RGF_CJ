# 类
## class EvTouch
```cj
public open class EvTouch <: EvCore
```
多指触控 - 事件参数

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


### let nInputsCount
```cj
public let nInputsCount: UInt32
```


