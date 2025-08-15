# 类

<h2 id="class-evmouseactivate">class EvMouseActivate</h2>

鼠标激活窗口 - 事件参数
- 代码

```cj
public open class EvMouseActivate <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-hittest">let hitTest</h3>

光标位置的命中测试结果
- 代码

```cj
public let hitTest: EmHitTest
```
<h3 id="let-msmessage">let msMessage</h3>

触发此事件的鼠标窗口消息
- 代码

```cj
public let msMessage: Int32
```
<h3 id="let-parenthwnd">let parentHwnd</h3>

包含光标的窗口的句柄
- 代码

```cj
public let parentHwnd: RgfHwnd
```
