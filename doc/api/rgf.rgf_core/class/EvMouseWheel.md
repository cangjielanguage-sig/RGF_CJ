# 类

<h2 id="class-evmousewheel">class EvMouseWheel</h2>

鼠标滚轮滚动 - 事件参数
- 代码

```cj
public open class EvMouseWheel <: EvCore
```
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-delta">let delta</h3>


- 代码

```cj
public let delta: Int16
```
<h3 id="let-keyflags">let keyFlags</h3>


MK_CONTROL 0x0008 Ctrl 键已按下。
MK_LBUTTON 0x0001 鼠标左键已按下。
MK_MBUTTON 0x0010 鼠标中间按钮已按下。
MK_RBUTTON 0x0002 鼠标右键已按下。
MK_SHIFT 0x0004 SHIFT 键已按下。
MK_XBUTTON1 0x0020 XBUTTON1已按下。
MK_XBUTTON2 0x0040 XBUTTON2已按下。
- 代码

```cj
public let keyFlags: UInt32
```
<h3 id="let-point">let point</h3>


- 代码

```cj
public let point: Point
```
