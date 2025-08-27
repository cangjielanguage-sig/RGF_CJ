# 类

<h2 id="class-evsizing">class EvSizing</h2>

```cj
public open class EvSizing <: EvCore
```
窗口正在改变尺寸 - 事件参数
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


<h3 id="let-edge">let edge</h3>

```cj
public let edge: EmSizeEdge
```

<h3 id="var-rect">var rect</h3>

```cj
public var rect: Rect
```

