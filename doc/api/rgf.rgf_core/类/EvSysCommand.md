# 类

<h2 id="class-evsyscommand">class EvSysCommand</h2>

```cj
public open class EvSysCommand <: EvCore
```
系统命令 - 事件参数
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

<h3 id="let-cmd">let cmd</h3>

```cj
public let cmd: EmSysCommand
```
命令类型
<h3 id="let-point">let point</h3>

```cj
public let point:?Point
```
光标位置
