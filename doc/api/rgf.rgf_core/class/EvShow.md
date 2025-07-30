# 类

<h2 id="class-EvShow">class EvShow</h2>

可视状态变更 - 事件参数
- 代码

```cj
public open class EvShow <: EvCore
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
<h3 id="let-show">let show</h3>

是否正在显示窗口。 如果正在显示窗口，则此参数为 TRUE；如果正在隐藏窗口，则为 FALSE
- 代码

```cj
public let show: Bool
```
<h3 id="let-state">let state</h3>

变化状态
- 代码

```cj
public let state: EmShow
```
