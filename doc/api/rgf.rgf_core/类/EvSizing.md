# 类
## class EvSizing
```cj
public open class EvSizing <: EvCore
```
窗口正在改变尺寸 - 事件参数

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


### let edge
```cj
public let edge: EmSizeEdge
```


### var rect
```cj
public var rect: Rect
```


