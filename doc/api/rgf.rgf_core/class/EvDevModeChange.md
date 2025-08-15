# 类

<h2 id="class-evdevmodechange">class EvDevModeChange</h2>

用户更改设备模式设置 - 事件参数
- 代码

```cj
public open class EvDevModeChange <: EvCore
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
<h3 id="let-devicename">let deviceName</h3>

指定设备名称的字符串
- 代码

```cj
public let deviceName: String
```
