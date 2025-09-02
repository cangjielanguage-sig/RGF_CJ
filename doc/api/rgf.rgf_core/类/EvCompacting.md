# 类
## class EvCompacting
```cj
public open class EvCompacting <: EvCore
```
当系统在30到60秒间隔内检测到超过12.5%的系统时间用于压缩内存时触发压缩事件 - 事件参数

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

### let cpuRate
```cj
public let cpuRate: Float32
```
Cpu在压缩内上的占比

### let cpuTime
```cj
public let cpuTime: UInt32
```


