# 类

<h2 id="class-evparentnotify">class EvParentNotify</h2>

```cj
public open class EvParentNotify <: EvCore
```
父级通知 - 事件参数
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

<h3 id="let-high16bit">let high16Bit</h3>

```cj
public let high16Bit: UInt32
```

<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd:?RgfHwnd
```

<h3 id="let-msg">let msg</h3>

```cj
public let msg: UInt32
```

<h3 id="let-point">let point</h3>

```cj
public let point:?Point
```

