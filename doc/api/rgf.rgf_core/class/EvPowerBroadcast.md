# 类

<h2 id="class-evpowerbroadcast">class EvPowerBroadcast</h2>

电量状态广播 - 事件参数
- 代码

```cj
public open class EvPowerBroadcast <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-powerevent">let powerEvent</h3>


- 代码

```cj
public let powerEvent: EmPowerMsg
```
<h3 id="let-ptr">let ptr</h3>


- 代码

```cj
public let ptr: CPointer < Unit >
```
