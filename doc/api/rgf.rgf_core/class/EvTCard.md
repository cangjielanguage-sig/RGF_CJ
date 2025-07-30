# 类

<h2 id="class-EvTCard">class EvTCard</h2>

用户触发帮助卡片 - 事件参数
> 这个消息通常发送给那些通过 Windows Help 系统启动了培训卡片（Training Card）的应用程序

- 代码

```cj
public open class EvTCard <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>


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
<h3 id="let-actionData">let actionData</h3>


- 代码

```cj
public let actionData: UInt32
```
<h3 id="let-actionId">let actionId</h3>


- 代码

```cj
public let actionId: EmActionId
```
