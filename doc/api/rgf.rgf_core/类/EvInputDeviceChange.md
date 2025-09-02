# 类
## class EvInputDeviceChange
```cj
public open class EvInputDeviceChange <: EvCore
```
输入设备变更 - 事件参数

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

### let flag
```cj
public let flag: EmInputDeviceChange
```


### let handle
```cj
public let handle: CPointer < Unit >
```


