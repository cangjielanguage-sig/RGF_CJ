# 类

<h2 id="class-evdwmcolorizationcolorchanged">class EvDwmColorizationColorChanged</h2>

DWM着色器色彩变更 - 事件参数
- 代码

```cj
public open class EvDwmColorizationColorChanged <: EvCore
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
<h3 id="let-colorizationcolor">let colorizationColor</h3>

0xAARRGGBB
- 代码

```cj
public let colorizationColor: UInt32
```
<h3 id="let-opacity">let opacity</h3>


- 代码

```cj
public let opacity: Bool
```
