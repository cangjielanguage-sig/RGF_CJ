# 类

<h2 id="class-EvParentNotify">class EvParentNotify</h2>

父级通知 - 事件参数
- 代码

```cj
public open class EvParentNotify <: EvCore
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
<h3 id="let-high16Bit">let high16Bit</h3>


- 代码

```cj
public let high16Bit: UInt32
```
<h3 id="let-hwnd">let hwnd</h3>


- 代码

```cj
public let hwnd:?RgfHwnd
```
<h3 id="let-msg">let msg</h3>


- 代码

```cj
public let msg: UInt32
```
<h3 id="let-point">let point</h3>


- 代码

```cj
public let point:?Point
```
