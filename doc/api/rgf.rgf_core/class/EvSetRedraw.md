# 类

<h2 id="class-EvSetRedraw">class EvSetRedraw</h2>

设置是否可以重绘 - 事件参数
- 代码

```cj
public open class EvSetRedraw <: EvCore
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
<h3 id="let-redraw">let redraw</h3>

对象是否可以重画
- 代码

```cj
public let redraw: Bool
```
