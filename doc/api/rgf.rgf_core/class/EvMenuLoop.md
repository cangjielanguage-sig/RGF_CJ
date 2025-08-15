# 类

<h2 id="class-evmenuloop">class EvMenuLoop</h2>

菜单循环处理 - 事件参数
- 代码

```cj
public open class EvMenuLoop <: EvCore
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
<h3 id="let-istrackpopupmenu">let isTrackPopupMenu</h3>


- 代码

```cj
public let isTrackPopupMenu: Bool
```
