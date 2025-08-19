# 类

<h2 id="class-evsetredraw">class EvSetRedraw</h2>

```cj
public open class EvSetRedraw <: EvCore
```
设置是否可以重绘 - 事件参数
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

<h3 id="let-redraw">let redraw</h3>

```cj
public let redraw: Bool
```
对象是否可以重画
