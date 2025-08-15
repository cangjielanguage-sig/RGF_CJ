# 类

<h2 id="class-evseticon">class EvSetIcon</h2>

设置图标 - 事件参数
- 代码

```cj
public open class EvSetIcon <: EvCore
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
<h3 id="let-handle">let handle</h3>

请求图标句柄，有可能为空
- 代码

```cj
public let handle: CPointer < Unit >
```
<h3 id="let-icontype">let iconType</h3>

请求的icon类型(值只会为 Big 或 Small)
- 代码

```cj
public let iconType: EmIcon
```
