# 类
## class EvPointer
```cj
public open class EvPointer <: EvCore
```
窗口点位 - 事件参数

### func init\(UInt32\,UInt64\,Int64\)
```cj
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
相关标志位

### let point
```cj
public let point: Point
```
坐标

### let pointerId
```cj
public let pointerId: UInt32
```
指针标识符

