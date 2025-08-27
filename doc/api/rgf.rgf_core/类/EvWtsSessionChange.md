# 类

<h2 id="class-evwtssessionchange">class EvWtsSessionChange</h2>

```cj
public open class EvWtsSessionChange <: EvCore
```
通知应用程序会话状态的更改 - 事件参数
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

<h3 id="let-sessionid">let sessionId</h3>

```cj
public let sessionId: UInt32
```

<h3 id="let-state">let state</h3>

```cj
public let state: EmWinTerminalServerState
```
光标位置的命中测试结果
