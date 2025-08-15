# 类

<h2 id="class-evsetfont">class EvSetFont</h2>

设置字体 - 事件参数
- 代码

```cj
public open class EvSetFont <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-font">let font</h3>


- 代码

```cj
public let font:?CPointer < Unit >
```
<h3 id="let-redraw">let redraw</h3>


- 代码

```cj
public let redraw: Bool
```
