# 类

<h2 id="class-evshow">class EvShow</h2>

```cj
public open class EvShow <: EvCore
```
可视状态变更 - 事件参数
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

<h3 id="let-show">let show</h3>

```cj
public let show: Bool
```
是否正在显示窗口。 如果正在显示窗口，则此参数为 TRUE；如果正在隐藏窗口，则为 FALSE
<h3 id="let-state">let state</h3>

```cj
public let state: EmShow
```
变化状态
