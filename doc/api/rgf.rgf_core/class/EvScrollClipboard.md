# 类

<h2 id="class-evscrollclipboard">class EvScrollClipboard</h2>

剪贴板滚动 - 事件参数
- 代码

```cj
public open class EvScrollClipboard <: EvCore
```
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-hwnd">let hwnd</h3>

发送源控件句柄，可能为空
- 代码

```cj
public let hwnd: RgfHwnd
```
<h3 id="let-pos">let pos</h3>

滚动条值
- 代码

```cj
public let pos:?UInt32
```
<h3 id="let-sbcode">let sbCode</h3>

滚动条代码
- 代码

```cj
public let sbCode: EmScrollCode
```
