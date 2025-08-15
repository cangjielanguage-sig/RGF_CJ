# 类

<h2 id="class-evnextdlgctl">class EvNextDlgCtl</h2>

对话框焦点变更 - 事件参数
- 代码

```cj
public open class EvNextDlgCtl <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-hwnd">let hwnd</h3>

接收焦点的控件关联的句柄
- 代码

```cj
public let hwnd:?RgfHwnd
```
<h3 id="let-next">let next</h3>

允许Tab切换的下一个或上一个控件是否接收焦点
- 代码

```cj
public let next:?Bool
```
