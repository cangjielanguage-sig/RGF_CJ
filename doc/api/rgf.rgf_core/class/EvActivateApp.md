# 类

<h2 id="class-EvActivateApp">class EvActivateApp</h2>

跨应用窗口激活变更 - 事件参数
- 代码

```cj
public open class EvActivateApp <: EvCore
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
<h3 id="let-active">let active</h3>

指示窗口是激活还是停用。 如果正在激活窗口，则此参数为 TRUE ;如果正在停用窗口，则为 FALSE 。
- 代码

```cj
public let active: Bool
```
<h3 id="let-threadID">let threadID</h3>

线程标识符。 如果 wParam 参数为 TRUE， 则 lParam 是拥有正在停用的窗口的线程的标识符。 如果 wParam 为 FALSE， 则 lParam 是拥有正在激活的窗口的线程的标识符。
- 代码

```cj
public let threadID: UInt32
```
