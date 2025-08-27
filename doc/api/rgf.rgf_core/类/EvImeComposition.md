# 类

<h2 id="class-evimecomposition">class EvImeComposition</h2>

```cj
public open class EvImeComposition <: EvCore
```
输入法IME组合窗 - 事件参数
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

<h3 id="let-dbcschar">let dbcsChar</h3>

```cj
public let dbcsChar: UInt32
```
DBCS 字符
<h3 id="let-flags">let flags</h3>

```cj
public let flags: UInt32
```
GCS_RESULTCLAUSE                0x1000
