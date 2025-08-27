# 类

<h2 id="class-evtimer">class EvTimer</h2>

```cj
public open class EvTimer <: EvCore
```
定时消息 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```
定时器注册的函数

参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-idevent">let idEvent</h3>

```cj
public let idEvent: UInt32
```
定时器标识
