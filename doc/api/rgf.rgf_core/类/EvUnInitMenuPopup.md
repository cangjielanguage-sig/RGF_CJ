# 类
## class EvUnInitMenuPopup
```cj
public open class EvUnInitMenuPopup <: EvCore
```
下拉菜单或子菜单已销毁 - 事件参数

### func init\(UInt64\,Int64\)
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
MF_SYSMENU 0x00002000 项包含在窗口菜单中。 lParam 参数包含与消息关联的菜单的句柄。

### let handle
```cj
public let handle: CPointer < Unit >
```
菜单句柄

