# 类

<h2 id="class-evmenuidx">class EvMenuIdx</h2>

菜单索引 - 事件参数
- 代码

```cj
public open class EvMenuIdx <: EvCore
```
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-handle">let handle</h3>

菜单句柄
- 代码

```cj
public let handle: CPointer < Unit >
```
<h3 id="let-index">let index</h3>

菜单索引
- 代码

```cj
public let index: UInt32
```
