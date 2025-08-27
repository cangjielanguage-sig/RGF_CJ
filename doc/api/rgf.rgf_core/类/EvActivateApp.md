# 类

<h2 id="class-evactivateapp">class EvActivateApp</h2>

```cj
public open class EvActivateApp <: EvCore
```
跨应用窗口激活变更 - 事件参数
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

<h3 id="let-active">let active</h3>

```cj
public let active: Bool
```
指示窗口是激活还是停用。 如果正在激活窗口，则此参数为 TRUE ;如果正在停用窗口，则为 FALSE 。
<h3 id="let-threadid">let threadID</h3>

```cj
public let threadID: UInt32
```
线程标识符。 如果 wParam 参数为 TRUE， 则 lParam 是拥有正在停用的窗口的线程的标识符。 如果 wParam 为 FALSE， 则 lParam 是拥有正在激活的窗口的线程的标识符。
