# 类

<h2 id="class-evpointeractivate">class EvPointerActivate</h2>

窗口点位激活 - 事件参数
- 代码

```cj
public open class EvPointerActivate <: EvCore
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
<h3 id="let-hittest">let hitTest</h3>

位置的命中测试结果
- 代码

```cj
public let hitTest: EmHitTest
```
<h3 id="let-hwnd">let hwnd</h3>

激活窗口句柄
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
