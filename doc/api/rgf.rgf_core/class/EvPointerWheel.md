# 类

<h2 id="class-evpointerwheel">class EvPointerWheel</h2>

旋转滚轮 - 事件参数
- 代码

```cj
public open class EvPointerWheel <: EvCore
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
<h3 id="let-delta">let delta</h3>


- 代码

```cj
public let delta: Int16
```
<h3 id="let-point">let point</h3>


- 代码

```cj
public let point: Point
```
<h3 id="let-pointerid">let pointerId</h3>

指针标识符
- 代码

```cj
public let pointerId: UInt32
```
