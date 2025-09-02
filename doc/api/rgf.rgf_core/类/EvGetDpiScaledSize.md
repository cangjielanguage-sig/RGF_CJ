# 类
## class EvGetDpiScaledSize
```cj
public open class EvGetDpiScaledSize <: EvCore
```
窗口DPI缩放变更 - 事件参数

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


### let dpi
```cj
public let dpi: UInt32
```


### let size
```cj
public let size: Size
```


