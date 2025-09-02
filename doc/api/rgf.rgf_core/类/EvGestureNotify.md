# 类
## class EvGestureNotify
```cj
public open class EvGestureNotify <: EvCore
```
手势触控通知 - 事件参数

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
@OverflowWrapping
public func postProcess()
```


### var cbSize
```cj
public var cbSize: UInt32
```


### var dwFlags
```cj
public var dwFlags: UInt32
```


### var dwInstanceID
```cj
public var dwInstanceID: UInt32
```


### var hwndTarget
```cj
public var hwndTarget: RgfHwnd
```


### var ptsLocation
```cj
public var ptsLocation: Point
```


