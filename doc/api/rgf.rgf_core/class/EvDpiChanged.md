# 类

<h2 id="class-evdpichanged">class EvDpiChanged</h2>

```cj
public open class EvDpiChanged <: EvCore
```
DPI变更 - 事件参数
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

<h3 id="let-dpix">let dpiX</h3>

```cj
public let dpiX: UInt32
```

<h3 id="let-dpiy">let dpiY</h3>

```cj
public let dpiY: UInt32
```

<h3 id="let-rect">let rect</h3>

```cj
public let rect: Rect
```

