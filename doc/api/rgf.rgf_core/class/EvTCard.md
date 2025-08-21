# 类

<h2 id="class-evtcard">class EvTCard</h2>

```cj
public open class EvTCard <: EvCore
```
用户触发帮助卡片 - 事件参数
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>这个消息通常发送给那些通过 Windows Help 系统启动了培训卡片（Training Card）的应用程序</p>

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

<h3 id="let-actiondata">let actionData</h3>

```cj
public let actionData: UInt32
```

<h3 id="let-actionid">let actionId</h3>

```cj
public let actionId: EmActionId
```

