# 类
## class EvGetIcon
```cj
public open class EvGetIcon <: EvCore
```
获取图标 - 事件参数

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

### let dpi
```cj
public let dpi: UInt32
```
请求的dpi

### let iconType
```cj
public let iconType: EmIcon
```
请求的icon类型

