# 类

<h2 id="class-evdwmwindowmaximizedchange">class EvDwmWindowMaximizedChange</h2>

DWM窗口最大化变更 - 事件参数
- 代码

```cj
public open class EvDwmWindowMaximizedChange <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-ismaximized">let isMaximized</h3>


- 代码

```cj
public let isMaximized: Bool
```
