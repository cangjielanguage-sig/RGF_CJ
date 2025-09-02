# 类
## class EvPointerWheel
```cj
public open class EvPointerWheel <: EvCore
```
旋转滚轮 - 事件参数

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

### let delta
```cj
public let delta: Int16
```


### let point
```cj
public let point: Point
```


### let pointerId
```cj
public let pointerId: UInt32
```
指针标识符

