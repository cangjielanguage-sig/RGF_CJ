# 类

<h2 id="class-evpointer">class EvPointer</h2>

```cj
public open class EvPointer <: EvCore
```
窗口点位 - 事件参数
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

<h3 id="let-flags">let flags</h3>

```cj
public let flags: UInt32
```
相关标志位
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
