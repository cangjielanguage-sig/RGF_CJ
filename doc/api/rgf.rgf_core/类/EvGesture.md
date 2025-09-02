# 类
## class EvGesture
```cj
public open class EvGesture <: EvCore
```
手势触控 - 事件参数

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

### let arguments
```cj
public let arguments: UInt64
```
参数信息

### let handle
```cj
public let handle: CPointer < Unit >
```
信息句柄

