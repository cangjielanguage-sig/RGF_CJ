# 类

<h2 id="class-EvGetIcon">class EvGetIcon</h2>

获取图标 - 事件参数
- 代码

```cj
public open class EvGetIcon <: EvCore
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
<h3 id="let-dpi">let dpi</h3>

请求的dpi
- 代码

```cj
public let dpi: UInt32
```
<h3 id="let-iconType">let iconType</h3>

请求的icon类型
- 代码

```cj
public let iconType: EmIcon
```
