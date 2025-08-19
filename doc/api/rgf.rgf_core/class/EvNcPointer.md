# 类

<h2 id="class-evncpointer">class EvNcPointer</h2>

```cj
public open class EvNcPointer <: EvCore
```
非客户区点位 - 事件参数
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>

```cj
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-hittest">let hitTest</h3>

```cj
public let hitTest: EmHitTest
```
位置的命中测试结果
<h3 id="let-point">let point</h3>

```cj
public let point: Point
```
坐标
<h3 id="let-pointerid">let pointerId</h3>

```cj
public let pointerId: UInt32
```
指针标识符
