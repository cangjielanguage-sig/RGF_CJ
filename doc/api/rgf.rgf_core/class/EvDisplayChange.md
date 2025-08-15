# 类

<h2 id="class-evdisplaychange">class EvDisplayChange</h2>

显示器变更 - 事件参数
- 代码

```cj
public open class EvDisplayChange <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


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
<h3 id="let-pxbit">let pxBit</h3>

显示的新图像深度，以每像素位数为单位
- 代码

```cj
public let pxBit: UInt32
```
<h3 id="let-resolution">let resolution</h3>

屏幕分辨率
- 代码

```cj
public let resolution: Size
```
