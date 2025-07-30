# 类

<h2 id="class-EvDwmNcRenderingChanged">class EvDwmNcRenderingChanged</h2>

DWM非客户区渲染变更 - 事件参数
- 代码

```cj
public open class EvDwmNcRenderingChanged <: EvCore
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
<h3 id="let-isRendering">let isRendering</h3>


- 代码

```cj
public let isRendering: Bool
```
