# 类

<h2 id="class-evncmouse">class EvNcMouse</h2>

非客户区鼠标操作 - 事件参数
- 代码

```cj
public open class EvNcMouse <: EvCore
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
