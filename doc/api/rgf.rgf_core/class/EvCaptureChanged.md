# 类

<h2 id="class-evcapturechanged">class EvCaptureChanged</h2>

```cj
public open class EvCaptureChanged <: EvCore
```
鼠标捕获状态变更 - 事件参数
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
public let hwnd: RgfHwnd
```
获取鼠标捕获的窗口的句柄
