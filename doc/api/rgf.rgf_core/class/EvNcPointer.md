# 类

<h2 id="class-evncpointer">class EvNcPointer</h2>

非客户区点位 - 事件参数
- 代码

```cj
public open class EvNcPointer <: EvCore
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
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-hittest">let hitTest</h3>

位置的命中测试结果
- 代码

```cj
public let hitTest: EmHitTest
```
<h3 id="let-point">let point</h3>

坐标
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
