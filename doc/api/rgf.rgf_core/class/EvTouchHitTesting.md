# 类

<h2 id="class-evtouchhittesting">class EvTouchHitTesting</h2>

```cj
public open class EvTouchHitTesting <: EvCore
```
多指触控命中测试 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="func-postprocess">func postProcess()</h3>

```cj
public func postProcess()
```


<h3 id="var-boundingbox">var boundingBox</h3>

```cj
public var boundingBox: Rect
```

<h3 id="var-nonoccludedboundingbox">var nonOccludedBoundingBox</h3>

```cj
public var nonOccludedBoundingBox: Rect
```

<h3 id="var-orientation">var orientation</h3>

```cj
public var orientation: UInt32
```

<h3 id="var-point">var point</h3>

```cj
public var point: Point
```

<h3 id="var-pointerid">var pointerId</h3>

```cj
public var pointerId: UInt32
```

