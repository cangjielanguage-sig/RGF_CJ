# 类

<h2 id="class-EvQueryEndSession">class EvQueryEndSession</h2>

查询结束会话 - 事件参数
> 用户选择结束会话或应用程序调用某个系统关闭函数时触发

- 代码

```cj
public open class EvQueryEndSession <: EvCore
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
<h3 id="let-clossApp">let clossApp</h3>

应用程序使用的文件必须替换、系统正在服务或系统资源耗尽。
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
<h3 id="let-loggingOff">let loggingOff</h3>

用户正在注销
- 代码

```cj
public let loggingOff: Bool
```
