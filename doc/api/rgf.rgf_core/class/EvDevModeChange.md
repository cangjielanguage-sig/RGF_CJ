# 类

<h2 id="class-evdevmodechange">class EvDevModeChange</h2>

```cj
public open class EvDevModeChange <: EvCore
```
用户更改设备模式设置 - 事件参数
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

<h3 id="let-devicename">let deviceName</h3>

```cj
public let deviceName: String
```
指定设备名称的字符串
