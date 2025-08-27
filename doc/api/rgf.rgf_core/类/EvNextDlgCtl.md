# 类

<h2 id="class-evnextdlgctl">class EvNextDlgCtl</h2>

```cj
public open class EvNextDlgCtl <: EvCore
```
对话框焦点变更 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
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
接收焦点的控件关联的句柄
<h3 id="let-next">let next</h3>

```cj
public let next:?Bool
```
允许Tab切换的下一个或上一个控件是否接收焦点
