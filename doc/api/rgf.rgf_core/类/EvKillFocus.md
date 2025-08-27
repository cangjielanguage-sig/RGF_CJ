# 类

<h2 id="class-evkillfocus">class EvKillFocus</h2>

```cj
public open class EvKillFocus <: EvCore
```
失去焦点 - 事件参数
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
接收键盘焦点的窗口的句柄
