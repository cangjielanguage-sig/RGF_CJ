# 类

<h2 id="class-evtouchhittesting">class EvTouchHitTesting</h2>

多指触控命中测试 - 事件参数
- 代码

```cj
public open class EvTouchHitTesting <: EvCore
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
<h3 id="func-postprocess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
```
<h3 id="var-boundingbox">var boundingBox</h3>


- 代码

```cj
public var boundingBox: Rect
```
<h3 id="var-nonoccludedboundingbox">var nonOccludedBoundingBox</h3>


- 代码

```cj
public var nonOccludedBoundingBox: Rect
```
<h3 id="var-orientation">var orientation</h3>


- 代码

```cj
public var orientation: UInt32
```
<h3 id="var-point">var point</h3>


- 代码

```cj
public var point: Point
```
<h3 id="var-pointerid">var pointerId</h3>


- 代码

```cj
public var pointerId: UInt32
```
