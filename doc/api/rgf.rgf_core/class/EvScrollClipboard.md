# 类

<h2 id="class-evscrollclipboard">class EvScrollClipboard</h2>

```cj
public open class EvScrollClipboard <: EvCore
```
剪贴板滚动 - 事件参数
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd: RgfHwnd
```
发送源控件句柄，可能为空
<h3 id="let-pos">let pos</h3>

```cj
public let pos:?UInt32
```
滚动条值
<h3 id="let-sbcode">let sbCode</h3>

```cj
public let sbCode: EmScrollCode
```
滚动条代码
