# 类
## class EvTouchHitTesting
```cj
public open class EvTouchHitTesting <: EvCore
```
多指触控命中测试 - 事件参数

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

### func postProcess\(\)
```cj
public func postProcess()
```


### var boundingBox
```cj
public var boundingBox: Rect
```


### var nonOccludedBoundingBox
```cj
public var nonOccludedBoundingBox: Rect
```


### var orientation
```cj
public var orientation: UInt32
```


### var point
```cj
public var point: Point
```


### var pointerId
```cj
public var pointerId: UInt32
```


