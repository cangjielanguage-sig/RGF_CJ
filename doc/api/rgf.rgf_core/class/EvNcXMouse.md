# 类

<h2 id="class-evncxmouse">class EvNcXMouse</h2>

非客户区X鼠标操作 - 事件参数
- 代码

```cj
public open class EvNcXMouse <: EvCore
```
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-key">let key</h3>


- 代码

```cj
public let key: EmKey
```
<h3 id="let-point">let point</h3>


- 代码

```cj
public let point: Point
```
<h3 id="let-xbutton">let xButton</h3>


- 代码

```cj
public let xButton: UInt32
```
