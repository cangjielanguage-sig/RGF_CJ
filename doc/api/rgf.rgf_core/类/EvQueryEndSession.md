# 类

<h2 id="class-evqueryendsession">class EvQueryEndSession</h2>

```cj
public open class EvQueryEndSession <: EvCore
```
查询结束会话 - 事件参数
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>用户选择结束会话或应用程序调用某个系统关闭函数时触发</p>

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

<h3 id="let-clossapp">let clossApp</h3>

```cj
public let clossApp: Bool
```
应用程序使用的文件必须替换、系统正在服务或系统资源耗尽。
<h3 id="let-critical">let critical</h3>

```cj
public let critical: Bool
```
应用程序被强制关闭。
<h3 id="let-loggingoff">let loggingOff</h3>

```cj
public let loggingOff: Bool
```
用户正在注销
