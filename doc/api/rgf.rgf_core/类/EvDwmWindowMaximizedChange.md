# 类
## class EvDwmWindowMaximizedChange
```cj
public open class EvDwmWindowMaximizedChange <: EvCore
```
DWM窗口最大化变更 - 事件参数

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

### let isMaximized
```cj
public let isMaximized: Bool
```


