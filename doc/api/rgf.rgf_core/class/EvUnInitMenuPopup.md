# 类

<h2 id="class-evuninitmenupopup">class EvUnInitMenuPopup</h2>

下拉菜单或子菜单已销毁 - 事件参数
- 代码

```cj
public open class EvUnInitMenuPopup <: EvCore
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
<h3 id="let-flags">let flags</h3>


MF_SYSMENU 0x00002000 项包含在窗口菜单中。 lParam 参数包含与消息关联的菜单的句柄。
- 代码

```cj
public let flags: UInt32
```
<h3 id="let-handle">let handle</h3>

菜单句柄
- 代码

```cj
public let handle: CPointer < Unit >
```
