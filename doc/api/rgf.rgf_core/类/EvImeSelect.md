# 类

<h2 id="class-evimeselect">class EvImeSelect</h2>

```cj
public open class EvImeSelect <: EvCore
```
输入法IME选择 - 事件参数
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

<h3 id="let-handle">let handle</h3>

```cj
public let handle: CPointer < Unit >
```

<h3 id="let-select">let select</h3>

```cj
public let select: Bool
```

