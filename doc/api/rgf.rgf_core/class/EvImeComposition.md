# 类

<h2 id="class-evimecomposition">class EvImeComposition</h2>

输入法IME组合窗 - 事件参数
- 代码

```cj
public open class EvImeComposition <: EvCore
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
<h3 id="let-dbcschar">let dbcsChar</h3>

DBCS 字符
- 代码

```cj
public let dbcsChar: UInt32
```
<h3 id="let-flags">let flags</h3>

GCS_RESULTCLAUSE                0x1000
- 代码

```cj
public let flags: UInt32
```
