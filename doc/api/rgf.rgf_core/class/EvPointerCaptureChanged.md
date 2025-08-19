# 类

<h2 id="class-evpointercapturechanged">class EvPointerCaptureChanged</h2>

```cj
public open class EvPointerCaptureChanged <: EvCore
```
窗口点位捕获状态变更 - 事件参数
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
public let hwnd: RgfHwnd
```
捕获输入的窗口句柄
<h3 id="let-pointerid">let pointerId</h3>

```cj
public let pointerId: UInt32
```
指针标识符
