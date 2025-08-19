# 类

<h2 id="class-evcalcsize">class EvCalcSize</h2>

```cj
public open class EvCalcSize <: EvCore
```
计算窗口矩形 - 事件参数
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


<h3 id="let-calcvalidrects">let calcValidRects</h3>

```cj
public let calcValidRects: Bool
```
指定应用程序是否应指定工作区的哪个部分包含有效信息
<h3 id="var-cx">var cx</h3>

```cj
public var cx: Int32
```

<h3 id="var-cy">var cy</h3>

```cj
public var cy: Int32
```

<h3 id="var-flags">var flags</h3>

```cj
public var flags: UInt32
```

<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd: RgfHwnd
```

<h3 id="let-hwndinsertafter">let hwndInsertAfter</h3>

```cj
public let hwndInsertAfter: RgfHwnd
```

<h3 id="var-rect1">var rect1</h3>

```cj
public var rect1: Rect
```
窗口当前位置矩形，（返回: 窗口返回的工作区矩形）
<h3 id="var-rect2">var rect2</h3>

```cj
public var rect2: Rect
```
移动窗口之前窗口的坐标，（返回: 有效的目标矩形）
<h3 id="var-rect3">var rect3</h3>

```cj
public var rect3: Rect
```
移动窗口之前窗口工作区的坐标，（返回: 有效的源矩形）
<h3 id="var-x">var x</h3>

```cj
public var x: Int32
```

<h3 id="var-y">var y</h3>

```cj
public var y: Int32
```

