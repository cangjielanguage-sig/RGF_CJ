# 类

<h2 id="class-EvTouch">class EvTouch</h2>

多指触控 - 事件参数
- 代码

```cj
public open class EvTouch <: EvCore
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
<h3 id="let-handle">let handle</h3>


- 代码

```cj
public let handle: CPointer < Unit >
```
<h3 id="let-nInputsCount">let nInputsCount</h3>


- 代码

```cj
public let nInputsCount: UInt32
```
