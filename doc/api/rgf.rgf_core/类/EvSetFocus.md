# 类

<h2 id="class-evsetfocus">class EvSetFocus</h2>

```cj
public open class EvSetFocus <: EvCore
```
获得焦点 - 事件参数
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

<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd:?RgfHwnd
```
已失去键盘焦点的窗口的句柄
