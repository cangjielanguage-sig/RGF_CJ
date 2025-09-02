# 类
## class WinMenu
```cj
public open class WinMenu <: Menu
```
窗口菜单栏

### func createPopup\(\)
```cj
public static func createPopup(): Menu
```
创建弹出式菜单

返回: 

- Menu 菜单类

### func create\(RgfHwnd\)
```cj
public func create(hwnd: RgfHwnd): Bool
```
创建窗口菜单

参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|Rgf窗口句柄|

返回: 

- 是否成功创建

### func create\(HWND\)
```cj
public func create(hwnd: HWND): Bool
```
创建窗口菜单

参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|HWND|窗口句柄|

返回: 

- 是否成功创建

### func create\(WinCore\)
```cj
public func create(win: WinCore): Bool
```
创建窗口菜单

参数: 

|名称|类型|描述|
|---|---|---|
|win|WinCore|窗口类|

返回: 

- 是否成功创建

### func drawBar\(\)
```cj
public func drawBar(): Bool
```
重绘菜单栏

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>如果菜单栏在系统创建窗口后发生更改，则必须调用此函数来绘制更改后的菜单栏</p>

返回: 

- Bool 是否成功重绘

### func getItemRect\(UInt32\)
```cj
public func getItemRect(itemPos: UInt32): Option < Rect >
```
获取菜单项矩形

参数: 

|名称|类型|描述|
|---|---|---|
|itemPos|UInt32|菜单项偏移量|

返回: 

- 返回矩形

### func getSystem\(RgfHwnd\,Bool\)
```cj
public static func getSystem(hwnd: RgfHwnd, revert: Bool): Option < Menu >
```
获取窗口系统菜单

参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|Rgf窗口句柄|
|revert|Bool|是否为还原|

返回: 

- 非还原态返回菜单操作类

### func getSystem\(HWND\,Bool\)
```cj
public static func getSystem(hWnd: HWND, revert: Bool): Option < Menu >
```
获取窗口系统菜单

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|revert|Bool|是否为还原|

返回: 

- 非还原态返回菜单操作类

### func getSystem\(WinCore\,Bool\)
```cj
public static func getSystem(win: WinCore, revert: Bool): Option < Menu >
```
获取窗口系统菜单

参数: 

|名称|类型|描述|
|---|---|---|
|win|WinCore|窗口类|
|revert|Bool|是否为还原|

返回: 

- 非还原态返回菜单操作类

### func hiliteItem\(UInt32\,Bool\,Bool\)
```cj
public func hiliteItem(itemId: UInt32, hilite: Bool, useId!: Bool = true): Bool
```
突出显示菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识 或 偏移量|
|hilite|Bool|是否突出显示|
|useId|Bool|决定 itemId 参数是 菜单ID 还是 偏移量|

返回: 

- Bool 是否设置成功

### func itemFromPoint\(Point\)
```cj
public func itemFromPoint(screenPos: Point): Option < Int32 >
```
获取点位菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|screenPos|Point|点坐标|

返回: 

- 返回偏移量位置

