# 类

<h2 id="class-EvKillFocus">class EvKillFocus</h2>

失去焦点 - 事件参数
- 代码

```cj
public open class EvKillFocus <: EvCore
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
<h3 id="let-hwnd">let hwnd</h3>

接收键盘焦点的窗口的句柄
- 代码

```cj
public let hwnd:?RgfHwnd
```
