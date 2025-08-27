# 类

<h2 id="class-evcompacting">class EvCompacting</h2>

```cj
public open class EvCompacting <: EvCore
```
当系统在30到60秒间隔内检测到超过12.5%的系统时间用于压缩内存时触发压缩事件 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-cpurate">let cpuRate</h3>

```cj
public let cpuRate: Float32
```
Cpu在压缩内上的占比
<h3 id="let-cputime">let cpuTime</h3>

```cj
public let cpuTime: UInt32
```

