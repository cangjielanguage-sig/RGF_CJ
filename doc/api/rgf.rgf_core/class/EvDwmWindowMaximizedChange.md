# 类

<h2 id="class-evdwmwindowmaximizedchange">class EvDwmWindowMaximizedChange</h2>

```cj
public open class EvDwmWindowMaximizedChange <: EvCore
```
DWM窗口最大化变更 - 事件参数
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

<h3 id="let-ismaximized">let isMaximized</h3>

```cj
public let isMaximized: Bool
```

