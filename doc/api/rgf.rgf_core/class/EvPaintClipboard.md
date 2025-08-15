# 类

<h2 id="class-evpaintclipboard">class EvPaintClipboard</h2>

剪贴板重绘触发 - 事件参数
- 代码

```cj
public open class EvPaintClipboard <: EvCore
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
<h3 id="let-handle">let handle</h3>


- 代码

```cj
public let handle: CPointer < Unit >
```
<h3 id="let-hwnd">let hwnd</h3>


- 代码

```cj
public let hwnd: RgfHwnd
```
