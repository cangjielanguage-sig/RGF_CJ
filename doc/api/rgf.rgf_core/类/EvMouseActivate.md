# 类

<h2 id="class-evmouseactivate">class EvMouseActivate</h2>

```cj
public open class EvMouseActivate <: EvCore
```
鼠标激活窗口 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-hittest">let hitTest</h3>

```cj
public let hitTest: EmHitTest
```
光标位置的命中测试结果
<h3 id="let-msmessage">let msMessage</h3>

```cj
public let msMessage: Int32
```
触发此事件的鼠标窗口消息
<h3 id="let-parenthwnd">let parentHwnd</h3>

```cj
public let parentHwnd: RgfHwnd
```
包含光标的窗口的句柄
