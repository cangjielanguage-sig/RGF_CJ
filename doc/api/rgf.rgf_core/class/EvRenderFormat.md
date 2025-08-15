# 类

<h2 id="class-evrenderformat">class EvRenderFormat</h2>

呈现剪贴板 - 事件参数
- 代码

```cj
public open class EvRenderFormat <: EvCore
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
<h3 id="let-format">let format</h3>


- 代码

```cj
public let format: EmClipboardFormat
```
