# 类

<h2 id="class-EvGetDpiScaledSize">class EvGetDpiScaledSize</h2>

窗口DPI缩放变更 - 事件参数
- 代码

```cj
public open class EvGetDpiScaledSize <: EvCore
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
<h3 id="func-postProcess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
```
<h3 id="let-dpi">let dpi</h3>


- 代码

```cj
public let dpi: UInt32
```
<h3 id="let-size">let size</h3>


- 代码

```cj
public let size: Size
```
