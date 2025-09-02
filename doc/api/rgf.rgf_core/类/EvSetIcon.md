# 类
## class EvSetIcon
```cj
public open class EvSetIcon <: EvCore
```
设置图标 - 事件参数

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

### let handle
```cj
public let handle: CPointer < Unit >
```
请求图标句柄，有可能为空

### let iconType
```cj
public let iconType: EmIcon
```
请求的icon类型(值只会为 Big 或 Small)

