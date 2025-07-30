# 类

<h2 id="class-EvGesture">class EvGesture</h2>

手势触控 - 事件参数
- 代码

```cj
public open class EvGesture <: EvCore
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
<h3 id="let-arguments">let arguments</h3>

参数信息
- 代码

```cj
public let arguments: UInt64
```
<h3 id="let-handle">let handle</h3>

信息句柄
- 代码

```cj
public let handle: CPointer < Unit >
```
