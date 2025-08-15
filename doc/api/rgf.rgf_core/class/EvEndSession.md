# 类

<h2 id="class-evendsession">class EvEndSession</h2>

结束会话
- 代码

```cj
public open class EvEndSession <: EvCore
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
<h3 id="let-clossapp">let clossApp</h3>


如果 wParam 为 TRUE，则必须关闭应用程序。任何数据都应自动保存，而不提示用户。 
当应用程序使用需要替换的文件、必须为系统提供服务或系统资源耗尽时，重启管理器会发送此消息。
如果应用程序已注册使用 RegisterApplicationRestart 函数进行重启，则会重启。
如果 wParam 为 FALSE，则应用程序不应关闭。
- 代码

```cj
public let clossApp: Bool
```
<h3 id="let-critical">let critical</h3>

应用程序被强制关闭。
- 代码

```cj
public let critical: Bool
```
<h3 id="let-isending">let isEnding</h3>

如果会话正在结束，则此参数为 TRUE;会话可以在所有应用程序返回处理此消息后的任何时间结束。 否则为 FALSE。
- 代码

```cj
public let isEnding: Bool
```
<h3 id="let-loggingoff">let loggingOff</h3>

用户正在注销
- 代码

```cj
public let loggingOff: Bool
```
