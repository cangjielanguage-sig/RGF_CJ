# 类
## class Menu
```cj
public open class Menu <: IObjLink
```
基础菜单

### func append\(String,UInt32,MenuEnable,Bool,MenuBreak,Bool\)
```cj
public func append(content: String, itemId: UInt32, enable!: MenuEnable = MenuEnable.Enabled, checked!: Bool = false, barBreak!: MenuBreak = MenuBreak.None, ownerDraw!: Bool = false)
```
添加 文本 菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|content|String||
|itemId|UInt32|菜单标识|
|enable|MenuEnable|是否可用|
|checked|Bool|是否选中|
|barBreak|MenuBreak|是否新行新列|
|ownerDraw|Bool|绘制托管|

返回: 

- 成功且指定项存在标识符时，返回标识符

### func append\(String,Menu,MenuEnable,Bool,MenuBreak,Bool\)
```cj
public func append(content: String, menu: Menu, enable!: MenuEnable = MenuEnable.Enabled, checked!: Bool = false, barBreak!: MenuBreak = MenuBreak.None, ownerDraw!: Bool = false)
```
添加 文本 子菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|content|String||
|menu|Menu|子菜单|
|enable|MenuEnable|是否可用|
|checked|Bool|是否选中|
|barBreak|MenuBreak|是否置于新行或新列|
|ownerDraw|Bool|绘制托管|

返回: 

- 成功且指定项存在标识符时，返回标识符

### func delete\(UInt32,Bool\)
```cj
public func delete(itemId: UInt32, useId!: Bool = true): Bool
```
删除指定项

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识 或 偏移量|
|useId|Bool|决定 itemId 参数是 菜单ID 还是 偏移量|

返回: 

- 是否成功

### func enableItem\(UInt32,MenuEnable,Bool\)
```cj
public func enableItem(itemId: UInt32, enable: MenuEnable, useId!: Bool = true): Bool
```
检查菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识 或 偏移量|
|enable|MenuEnable|是否可用|
|useId|Bool|决定 itemId 参数是 菜单ID 还是 偏移量|

返回: 

- 是否设置成功

### func end\(\)
```cj
public func end(): Bool
```
结束调用线程的活动菜单

返回: 

- 是否成功

### func getDefaultItem\(Bool,Bool,Bool\)
```cj
public func getDefaultItem(goIntoPopups!: Bool = false, useDisabled!: Bool = false, useId!: Bool = true): UInt32
```
搜索默认项

参数: 

|名称|类型|描述|
|---|---|---|
|goIntoPopups|Bool|是否进入子菜单|
|useDisabled|Bool|是否忽视禁用和灰度|
|useId|Bool|返回 ID 还是 偏移量|

返回: 

- 返回 菜单ID 或 偏移量

### func getInfo\(\)
```cj
public func getInfo(): Option < MenuInfo >
```
获取 菜单 信息

返回: 

- 成功返回菜单信息

### func getItemCount\(\)
```cj
public func getItemCount(): Int32
```
获取菜单项数量

返回: 

- 菜单项数量

### func getItemId\(Int32\)
```cj
public func getItemId(pos: Int32): Option < UInt32 >
```
检索位于菜单中指定位置的菜单项的菜单项标识符

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Int32|要检索其标识符的菜单项的从零开始的相对位置|

返回: 

- 成功且指定项存在标识符时，返回标识符

### func getItemInfo\(UInt32,Bool\)
```cj
public func getItemInfo(itemId: UInt32, useId!: Bool = true): Option < MenuItemInfo >
```
获取 菜单项信息

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID 或 偏移量|
|useId|Bool|使用 ID 还是 偏移量|

返回: 

- 成功返回菜单项信息

### func getItemRect\(Option<HWND>,UInt32\)
```cj
public func getItemRect(hWnd: Option < HWND >, itemPos: UInt32): Option < Rect >
```
获取菜单项矩形

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|Option<HWND>|窗口句柄|
|itemPos|UInt32|菜单项偏移量|

返回: 

- 返回矩形

### func getItemRect\(Option<RgfHwnd>,UInt32\)
```cj
public func getItemRect(hWnd: Option < RgfHwnd >, itemPos: UInt32): Option < Rect >
```
获取菜单项矩形

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|Option<RgfHwnd>|Rgf窗口句柄|
|itemPos|UInt32|菜单项偏移量|

返回: 

- 返回矩形

### func getItemRect\(Option<WinCore>,UInt32\)
```cj
public func getItemRect(win: Option < WinCore >, itemPos: UInt32): Option < Rect >
```
获取菜单项矩形

参数: 

|名称|类型|描述|
|---|---|---|
|win|Option<WinCore>|窗口类|
|itemPos|UInt32|菜单项偏移量|

返回: 

- 返回矩形

### func getSub\(Int32\)
```cj
public func getSub(pos: Int32): Option < Menu >
```
该函数取得被指定菜单激活的下拉式菜单或子菜单的句柄

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Int32|激活下拉式菜单或子菜单的菜单项相对于零的位置|

返回: 

- 成功返回菜单操作类

### func get\(Int32\)
```cj
public func get(vType: Int32): Option < Any >
```


参数: 

|名称|类型|描述|
|---|---|---|
|vType|Int32||

### func init\(HMENU\)
```cj
public init(menu: HMENU)
```
从菜单句柄创建菜单实例

参数: 

|名称|类型|描述|
|---|---|---|
|menu|HMENU|菜单句柄|

### func insertItem\(UInt32,MenuItemInfo,Bool\)
```cj
public func insertItem(itemId: UInt32, lpmi: MenuItemInfo, useId!: Bool = true): Bool
```
插入 菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID 或 偏移量|
|lpmi|MenuItemInfo|信息|
|useId|Bool|使用 ID 还是 偏移量|

返回: 

- 是否成功

### func isValid\(\)
```cj
public func isValid(): Bool
```


### func itemFromPoint\(Option<HWND>,Point\)
```cj
public func itemFromPoint(hWnd: Option < HWND >, screenPos: Point): Option < Int32 >
```
获取点位菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|Option<HWND>|窗口句柄|
|screenPos|Point|点坐标|

返回: 

- 返回偏移量位置

### func itemFromPoint\(Option<RgfHwnd>,Point\)
```cj
public func itemFromPoint(hWnd: Option < RgfHwnd >, screenPos: Point): Option < Int32 >
```
获取点位菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|hWnd|Option<RgfHwnd>|Rgf窗口句柄|
|screenPos|Point|点坐标|

返回: 

- 返回偏移量位置

### func itemFromPoint\(Option<WinCore>,Point\)
```cj
public func itemFromPoint(win: Option < WinCore >, screenPos: Point): Option < Int32 >
```
获取点位菜单项

参数: 

|名称|类型|描述|
|---|---|---|
|win|Option<WinCore>|窗口类|
|screenPos|Point|点坐标|

返回: 

- 返回偏移量位置

### func release\(\)
```cj
public func release(): Bool
```


### func remove\(UInt32,Bool\)
```cj
public func remove(itemId: UInt32, useId!: Bool = true): Bool
```
移除指定项

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>本函数不会释放菜单内存，从而允许菜单被反复使用</p>

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识 或 偏移量|
|useId|Bool|决定 itemId 参数是 菜单ID 还是 偏移量|

返回: 

- 是否成功

### func setDefaultItem\(UInt32,Bool\)
```cj
public func setDefaultItem(itemId: UInt32, useId!: Bool = true): Bool
```
设置默认项

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID 或 偏移量|
|useId|Bool|使用 ID 还是 偏移量|

返回: 

- 是否成功

### func setInfo\(MenuInfo\)
```cj
public func setInfo(info: MenuInfo): Bool
```
设置 菜单 信息

参数: 

|名称|类型|描述|
|---|---|---|
|info|MenuInfo|菜单信息|

返回: 

- 是否成功

### func setItemBitmaps\(UInt32,Icon,Icon,Bool\)
```cj
public func setItemBitmaps(itemId: UInt32, unchecked: Icon, checked: Icon, useId!: Bool = true)
```
设置菜单项未选择和选择状态下的图像

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID 或 偏移量|
|unchecked|Icon|未选中位图|
|checked|Icon|选中位图|
|useId|Bool|使用 ID 还是 偏移量|

返回: 

- 返回偏移量位置

### func setItemInfo\(UInt32,MenuItemInfo,Bool\)
```cj
public func setItemInfo(itemId: UInt32, lpmi: MenuItemInfo, useId!: Bool = true): Bool
```
设置 菜单项信息

参数: 

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID 或 偏移量|
|lpmi|MenuItemInfo|信息|
|useId|Bool|使用 ID 还是 偏移量|

返回: 

- 是否成功

### func set\(Any,Int32\)
```cj
public func set(vAny: Any, vType: Int32): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|vAny|Any||
|vType|Int32||

### func trackPopup\(INT,INT,HWND,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool\)
```cj
public func trackPopup(x: INT, y: INT, hWnd: HWND, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
弹出菜单

参数: 

|名称|类型|描述|
|---|---|---|
|x|INT|水平位置|
|y|INT|垂直位置|
|hWnd|HWND|窗口句柄|
|horizontal|MenuAlignH|菜单水平定位点|
|vertical|MenuAlignV|菜单垂直定位点|
|anmH|MenuAnimationH|菜单水平动画|
|anmV|MenuAnimationV|菜单垂直动画|
|notify|MenuNotify|消息通知|
|rButton|Bool|右键触发|

返回: 

- 是否成功

### func trackPopup\(INT,INT,RgfHwnd,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool\)
```cj
public func trackPopup(x: INT, y: INT, hWnd: RgfHwnd, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
弹出菜单

参数: 

|名称|类型|描述|
|---|---|---|
|x|INT|水平位置|
|y|INT|垂直位置|
|hWnd|RgfHwnd|Rgf窗口句柄|
|horizontal|MenuAlignH|菜单水平定位点|
|vertical|MenuAlignV|菜单垂直定位点|
|anmH|MenuAnimationH|菜单水平动画|
|anmV|MenuAnimationV|菜单垂直动画|
|notify|MenuNotify|消息通知|
|rButton|Bool|右键触发|

返回: 

- 是否成功

### func trackPopup\(INT,INT,WinCore,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool\)
```cj
public func trackPopup(x: INT, y: INT, win: WinCore, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
弹出菜单

参数: 

|名称|类型|描述|
|---|---|---|
|x|INT|水平位置|
|y|INT|垂直位置|
|win|WinCore||
|horizontal|MenuAlignH|菜单水平定位点|
|vertical|MenuAlignV|菜单垂直定位点|
|anmH|MenuAnimationH|菜单水平动画|
|anmV|MenuAnimationV|菜单垂直动画|
|notify|MenuNotify|消息通知|
|rButton|Bool|右键触发|

返回: 

- 是否成功

### func trackPopup\(Point,HWND,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool\)
```cj
public func trackPopup(pos: Point, hWnd: HWND, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
弹出菜单

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point|屏幕坐标系位置|
|hWnd|HWND|窗口句柄|
|horizontal|MenuAlignH|菜单水平定位点|
|vertical|MenuAlignV|菜单垂直定位点|
|anmH|MenuAnimationH|菜单水平动画|
|anmV|MenuAnimationV|菜单垂直动画|
|notify|MenuNotify|消息通知|
|rButton|Bool|右键触发|

返回: 

- 是否成功

### func trackPopup\(Point,RgfHwnd,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool\)
```cj
public func trackPopup(pos: Point, hWnd: RgfHwnd, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
弹出菜单

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point|屏幕坐标系位置|
|hWnd|RgfHwnd|Rgf窗口句柄|
|horizontal|MenuAlignH|菜单水平定位点|
|vertical|MenuAlignV|菜单垂直定位点|
|anmH|MenuAnimationH|菜单水平动画|
|anmV|MenuAnimationV|菜单垂直动画|
|notify|MenuNotify|消息通知|
|rButton|Bool|右键触发|

返回: 

- 是否成功

### func trackPopup\(Point,WinCore,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool\)
```cj
public func trackPopup(pos: Point, win: WinCore, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
弹出菜单

参数: 

|名称|类型|描述|
|---|---|---|
|pos|Point|屏幕坐标系位置|
|win|WinCore||
|horizontal|MenuAlignH|菜单水平定位点|
|vertical|MenuAlignV|菜单垂直定位点|
|anmH|MenuAnimationH|菜单水平动画|
|anmV|MenuAnimationV|菜单垂直动画|
|notify|MenuNotify|消息通知|
|rButton|Bool|右键触发|

返回: 

- 是否成功

### prop menu: RgfMenu
```cj
public prop menu: RgfMenu
```
获取菜单句柄

<p style="background:oklch(74% .16 232.661);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💡 </span>不推荐直接访问句柄，可能导致意料之外的问题</p>

