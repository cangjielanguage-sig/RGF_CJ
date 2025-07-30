# 类

<h2 id="class-EvInputDeviceChange">class EvInputDeviceChange</h2>

输入设备变更 - 事件参数
- 代码

```cj
public open class EvInputDeviceChange <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>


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
<h3 id="let-flag">let flag</h3>


- 代码

```cj
public let flag: EmInputDeviceChange
```
<h3 id="let-handle">let handle</h3>


- 代码

```cj
public let handle: CPointer < Unit >
```
