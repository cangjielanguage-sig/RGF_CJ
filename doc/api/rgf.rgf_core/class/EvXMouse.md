# 类

<h2 id="class-EvXMouse">class EvXMouse</h2>

X鼠标操作 - 事件参数
- 代码

```cj
public open class EvXMouse <: EvCore
```
<h3 id="func-initUInt32UInt64Int64">func init(UInt32,UInt64,Int64)</h3>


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
<h3 id="let-keyFlags">let keyFlags</h3>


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
<h3 id="let-xButton">let xButton</h3>


- 代码

```cj
public let xButton: UInt32
```
