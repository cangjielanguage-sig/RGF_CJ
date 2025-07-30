# 类

<h2 id="class-EvDwmSendIconicThumbnail">class EvDwmSendIconicThumbnail</h2>

DWM获取缩略图 - 事件参数
- 代码

```cj
public open class EvDwmSendIconicThumbnail <: EvCore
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
<h3 id="let-height">let height</h3>


- 代码

```cj
public let height: UInt32
```
<h3 id="let-width">let width</h3>


- 代码

```cj
public let width: UInt32
```
