# 类

<h2 id="class-evdisplaychange">class EvDisplayChange</h2>

```cj
public open class EvDisplayChange <: EvCore
```
显示器变更 - 事件参数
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

<h3 id="let-pxbit">let pxBit</h3>

```cj
public let pxBit: UInt32
```
显示的新图像深度，以每像素位数为单位
<h3 id="let-resolution">let resolution</h3>

```cj
public let resolution: Size
```
屏幕分辨率
