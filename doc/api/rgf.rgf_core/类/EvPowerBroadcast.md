# 类
## class EvPowerBroadcast
```cj
public open class EvPowerBroadcast <: EvCore
```
电量状态广播 - 事件参数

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

### let powerEvent
```cj
public let powerEvent: EmPowerMsg
```


### let ptr
```cj
public let ptr: CPointer < Unit >
```


