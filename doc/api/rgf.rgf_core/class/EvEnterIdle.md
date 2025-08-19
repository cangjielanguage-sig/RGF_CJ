# 类

<h2 id="class-eventeridle">class EvEnterIdle</h2>

```cj
public open class EvEnterIdle <: EvCore
```
进入空闲状态 - 事件参数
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

<h3 id="let-ftype">let fType</h3>

```cj
public let fType: EmMsgFilter
```
DialogBox 或 MessageBox
<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd: RgfHwnd
```
进入空闲态的句柄
