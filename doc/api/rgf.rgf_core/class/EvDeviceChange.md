# 类

<h2 id="class-evdevicechange">class EvDeviceChange</h2>

设备变更 - 事件参数
- 代码

```cj
public open class EvDeviceChange <: EvCore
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
<h3 id="let-deviceevent">let deviceEvent</h3>


- 代码

```cj
public let deviceEvent: EmDeviceMsg
```
<h3 id="let-ptr">let ptr</h3>


- 代码

```cj
public let ptr: CPointer < Unit >
```
