# 类

<h2 id="class-EvEnterIdle">class EvEnterIdle</h2>

进入空闲状态 - 事件参数
- 代码

```cj
public open class EvEnterIdle <: EvCore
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
<h3 id="let-fType">let fType</h3>

DialogBox 或 MessageBox
- 代码

```cj
public let fType: EmMsgFilter
```
<h3 id="let-hwnd">let hwnd</h3>

进入空闲态的句柄
- 代码

```cj
public let hwnd: RgfHwnd
```
