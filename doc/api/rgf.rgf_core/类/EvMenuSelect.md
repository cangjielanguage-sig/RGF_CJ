# 类
## class EvMenuSelect
```cj
public open class EvMenuSelect <: EvCore
```
菜单选中 - 事件参数

### func init\(UInt64,Int64\)
```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let flags
```cj
public let flags: UInt32
```
菜单标志，以下值之一或组合
        MF_BITMAP 0x00000004 项显示位图。
        MF_CHECKED 0x00000008 项已选中。
        MF_DISABLED 0x00000002 项已禁用。
        MF_GRAYED 0x00000001 项已灰显。
        MF_HILITE 0x00000080 项已突出显示。
        MF_MOUSESELECT 0x00008000 已使用鼠标选择项。
        MF_OWNERDRAW 0x00000100 项是所有者绘制的项。
        MF_POPUP 0x00000010 项打开了下拉菜单或子菜单。
        MF_SYSMENU 0x00002000 项包含在窗口菜单中。 lParam 参数包含与消息关联的菜单的句柄。

### let handle
```cj
public let handle: CPointer < Unit >
```
菜单句柄

### let itemID
```cj
public let itemID: UInt32
```
菜单索引

