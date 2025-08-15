# 类

<h2 id="class-evtimer">class EvTimer</h2>

定时消息 - 事件参数
- 代码

```cj
public open class EvTimer <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

定时器注册的函数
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
<h3 id="let-idevent">let idEvent</h3>

定时器标识
- 代码

```cj
public let idEvent: UInt32
```
