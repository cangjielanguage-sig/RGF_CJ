# 类

<h2 id="class-EvWtsSessionChange">class EvWtsSessionChange</h2>

通知应用程序会话状态的更改 - 事件参数
- 代码

```cj
public open class EvWtsSessionChange <: EvCore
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
<h3 id="let-sessionId">let sessionId</h3>


- 代码

```cj
public let sessionId: UInt32
```
<h3 id="let-state">let state</h3>

光标位置的命中测试结果
- 代码

```cj
public let state: EmWinTerminalServerState
```
