# 类
## class EvDeviceChange
```cj
public open class EvDeviceChange <: EvCore
```
设备变更 - 事件参数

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

### let deviceEvent
```cj
public let deviceEvent: EmDeviceMsg
```


### let ptr
```cj
public let ptr: CPointer < Unit >
```


