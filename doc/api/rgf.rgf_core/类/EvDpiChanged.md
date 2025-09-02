# 类
## class EvDpiChanged
```cj
public open class EvDpiChanged <: EvCore
```
DPI变更 - 事件参数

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

### let dpiX
```cj
public let dpiX: UInt32
```


### let dpiY
```cj
public let dpiY: UInt32
```


### let rect
```cj
public let rect: Rect
```


