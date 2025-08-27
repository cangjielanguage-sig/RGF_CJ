# 类

<h2 id="class-evinputdevicechange">class EvInputDeviceChange</h2>

```cj
public open class EvInputDeviceChange <: EvCore
```
输入设备变更 - 事件参数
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

<h3 id="let-flag">let flag</h3>

```cj
public let flag: EmInputDeviceChange
```

<h3 id="let-handle">let handle</h3>

```cj
public let handle: CPointer < Unit >
```

