# 类

<h2 id="class-evmenuidx">class EvMenuIdx</h2>

```cj
public open class EvMenuIdx <: EvCore
```
菜单索引 - 事件参数
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-handle">let handle</h3>

```cj
public let handle: CPointer < Unit >
```
菜单句柄
<h3 id="let-index">let index</h3>

```cj
public let index: UInt32
```
菜单索引
