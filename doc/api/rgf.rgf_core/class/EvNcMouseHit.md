# 类

<h2 id="class-evncmousehit">class EvNcMouseHit</h2>

非客户区鼠标命中测试 - 事件参数
- 代码

```cj
public open class EvNcMouseHit <: EvCore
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
<h3 id="let-hittest">let hitTest</h3>

光标位置的命中测试结果
- 代码

```cj
public let hitTest: EmHitTest
```
<h3 id="let-point">let point</h3>


- 代码

```cj
public let point: Point
```
