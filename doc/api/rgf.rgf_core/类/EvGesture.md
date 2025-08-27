# 类

<h2 id="class-evgesture">class EvGesture</h2>

```cj
public open class EvGesture <: EvCore
```
手势触控 - 事件参数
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

<h3 id="let-arguments">let arguments</h3>

```cj
public let arguments: UInt64
```
参数信息
<h3 id="let-handle">let handle</h3>

```cj
public let handle: CPointer < Unit >
```
信息句柄
