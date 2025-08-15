# 类

<h2 id="class-evpointercapturechanged">class EvPointerCaptureChanged</h2>

窗口点位捕获状态变更 - 事件参数
- 代码

```cj
public open class EvPointerCaptureChanged <: EvCore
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

捕获输入的窗口句柄
- 代码

```cj
public let hwnd: RgfHwnd
```
<h3 id="let-pointerid">let pointerId</h3>

指针标识符
- 代码

```cj
public let pointerId: UInt32
```
