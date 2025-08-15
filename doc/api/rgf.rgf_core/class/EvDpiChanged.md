# 类

<h2 id="class-evdpichanged">class EvDpiChanged</h2>

DPI变更 - 事件参数
- 代码

```cj
public open class EvDpiChanged <: EvCore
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
<h3 id="let-dpix">let dpiX</h3>


- 代码

```cj
public let dpiX: UInt32
```
<h3 id="let-dpiy">let dpiY</h3>


- 代码

```cj
public let dpiY: UInt32
```
<h3 id="let-rect">let rect</h3>


- 代码

```cj
public let rect: Rect
```
