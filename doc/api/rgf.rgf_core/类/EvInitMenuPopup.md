# 类
## class EvInitMenuPopup
```cj
public open class EvInitMenuPopup <: EvCore
```
初始化弹出式菜单 - 事件参数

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

### let hwnd
```cj
public let hwnd: RgfHwnd
```
要初始化的菜单的句柄

### let index
```cj
public let index: UInt32
```
菜单索引

### let sysMenu
```cj
public let sysMenu: Bool
```
是否为系统菜单

