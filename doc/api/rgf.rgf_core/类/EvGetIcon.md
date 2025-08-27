# 类

<h2 id="class-evgeticon">class EvGetIcon</h2>

```cj
public open class EvGetIcon <: EvCore
```
获取图标 - 事件参数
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

<h3 id="let-dpi">let dpi</h3>

```cj
public let dpi: UInt32
```
请求的dpi
<h3 id="let-icontype">let iconType</h3>

```cj
public let iconType: EmIcon
```
请求的icon类型
