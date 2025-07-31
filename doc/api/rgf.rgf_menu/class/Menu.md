# 类

<h2 id="class-Menu">class Menu</h2>

基础菜单
- 代码

```cj
public open class Menu <: IObjLink
```
<h3 id="func-appendStringUInt32MenuEnableBoolMenuBreakBool">func append(String,UInt32,MenuEnable,Bool,MenuBreak,Bool)</h3>

添加 文本 菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|content|String||
|itemId|UInt32|菜单标识|
|enable|MenuEnable|是否可用|
|checked|Bool|是否选中|
|barBreak|MenuBreak|是否新行新列|
|ownerDraw|Bool|绘制托管|
- 返回

|描述|
|---|
|成功且指定项存在标识符时，返回标识符|
- 代码

```cj
public func append(content: String, itemId: UInt32, enable!: MenuEnable = MenuEnable.Enabled, checked!: Bool = false, barBreak!: MenuBreak = MenuBreak.None, ownerDraw!: Bool = false)
```
<h3 id="func-appendStringMenuMenuEnableBoolMenuBreakBool">func append(String,Menu,MenuEnable,Bool,MenuBreak,Bool)</h3>

添加 文本 子菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|content|String||
|menu|Menu|子菜单|
|enable|MenuEnable|是否可用|
|checked|Bool|是否选中|
|barBreak|MenuBreak|是否置于新行或新列|
|ownerDraw|Bool|绘制托管|
- 返回

|描述|
|---|
|成功且指定项存在标识符时，返回标识符|
- 代码

```cj
public func append(content: String, menu: Menu, enable!: MenuEnable = MenuEnable.Enabled, checked!: Bool = false, barBreak!: MenuBreak = MenuBreak.None, ownerDraw!: Bool = false)
```
<h3 id="func-deleteUInt32Bool">func delete(UInt32,Bool)</h3>

删除指定项
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识或偏移量|
|useId|Bool|决定itemId参数是菜单ID还是偏移量|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func delete(itemId: UInt32, useId!: Bool = true): Bool
```
<h3 id="func-enableItemUInt32MenuEnableBool">func enableItem(UInt32,MenuEnable,Bool)</h3>

检查菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识或偏移量|
|enable|MenuEnable|是否可用|
|useId|Bool|决定itemId参数是菜单ID还是偏移量|
- 返回

|描述|
|---|
|是否设置成功|
- 代码

```cj
public func enableItem(itemId: UInt32, enable: MenuEnable, useId!: Bool = true): Bool
```
<h3 id="func-end">func end()</h3>

结束调用线程的活动菜单
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func end(): Bool
```
<h3 id="func-getInt32">func get(Int32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|vType|Int32||
- 代码

```cj
public func get(vType: Int32): Option < Any >
```
<h3 id="func-getDefaultItemBoolBoolBool">func getDefaultItem(Bool,Bool,Bool)</h3>

搜索默认项
- 参数

|名称|类型|描述|
|---|---|---|
|goIntoPopups|Bool|是否进入子菜单|
|useDisabled|Bool|是否忽视禁用和灰度|
|useId|Bool|返回ID还是偏移量|
- 返回

|描述|
|---|
|返回 菜单ID 或 偏移量|
- 代码

```cj
public func getDefaultItem(goIntoPopups!: Bool = false, useDisabled!: Bool = false, useId!: Bool = true): UInt32
```
<h3 id="func-getInfo">func getInfo()</h3>

获取 菜单 信息
- 返回

|描述|
|---|
|成功返回菜单信息|
- 代码

```cj
public func getInfo(): Option < MenuInfo >
```
<h3 id="func-getItemCount">func getItemCount()</h3>

获取菜单项数量
- 返回

|描述|
|---|
|菜单项数量|
- 代码

```cj
public func getItemCount(): Int32
```
<h3 id="func-getItemIdInt32">func getItemId(Int32)</h3>

检索位于菜单中指定位置的菜单项的菜单项标识符
- 参数

|名称|类型|描述|
|---|---|---|
|pos|Int32|要检索其标识符的菜单项的从零开始的相对位置|
- 返回

|描述|
|---|
|成功且指定项存在标识符时，返回标识符|
- 代码

```cj
public func getItemId(pos: Int32): Option < UInt32 >
```
<h3 id="func-getItemInfoUInt32Bool">func getItemInfo(UInt32,Bool)</h3>

获取 菜单项信息
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID或偏移量|
|useId|Bool|使用ID还是偏移量|
- 返回

|描述|
|---|
|成功返回菜单项信息|
- 代码

```cj
public func getItemInfo(itemId: UInt32, useId!: Bool = true): Option < MenuItemInfo >
```
<h3 id="func-getItemRectOptionHWNDUInt32">func getItemRect(Option<HWND>,UInt32)</h3>

获取菜单项矩形
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|Option<HWND>|窗口句柄|
|itemPos|UInt32|菜单项偏移量|
- 返回

|描述|
|---|
|返回矩形|
- 代码

```cj
public func getItemRect(hWnd: Option < HWND >, itemPos: UInt32): Option < Rect >
```
<h3 id="func-getItemRectOptionRgfHwndUInt32">func getItemRect(Option<RgfHwnd>,UInt32)</h3>

获取菜单项矩形
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|Option<RgfHwnd>|Rgf窗口句柄|
|itemPos|UInt32|菜单项偏移量|
- 返回

|描述|
|---|
|返回矩形|
- 代码

```cj
public func getItemRect(hWnd: Option < RgfHwnd >, itemPos: UInt32): Option < Rect >
```
<h3 id="func-getItemRectOptionWinCoreUInt32">func getItemRect(Option<WinCore>,UInt32)</h3>

获取菜单项矩形
- 参数

|名称|类型|描述|
|---|---|---|
|win|Option<WinCore>|窗口类|
|itemPos|UInt32|菜单项偏移量|
- 返回

|描述|
|---|
|返回矩形|
- 代码

```cj
public func getItemRect(win: Option < WinCore >, itemPos: UInt32): Option < Rect >
```
<h3 id="func-getSubInt32">func getSub(Int32)</h3>

该函数取得被指定菜单激活的下拉式菜单或子菜单的句柄
- 参数

|名称|类型|描述|
|---|---|---|
|pos|Int32|激活下拉式菜单或子菜单的菜单项相对于零的位置|
- 返回

|描述|
|---|
|成功返回菜单操作类|
- 代码

```cj
public func getSub(pos: Int32): Option < Menu >
```
<h3 id="func-initHMENU">func init(HMENU)</h3>

从菜单句柄创建菜单实例
- 参数

|名称|类型|描述|
|---|---|---|
|menu|HMENU|菜单句柄|
- 代码

```cj
public init(menu: HMENU)
```
<h3 id="func-insertItemUInt32MenuItemInfoBool">func insertItem(UInt32,MenuItemInfo,Bool)</h3>

插入 菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID或偏移量|
|lpmi|MenuItemInfo|信息|
|useId|Bool|使用ID还是偏移量|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func insertItem(itemId: UInt32, lpmi: MenuItemInfo, useId!: Bool = true): Bool
```
<h3 id="func-isValid">func isValid()</h3>


TODO 待增加的相关于 位图 的菜单操作方法
SetMenuItemBitmaps
- 代码

```cj
public func isValid(): Bool
```
<h3 id="func-itemFromPointOptionHWNDPoint">func itemFromPoint(Option<HWND>,Point)</h3>

获取点位菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|Option<HWND>|窗口句柄|
|screenPos|Point|点坐标|
- 返回

|描述|
|---|
|返回偏移量位置|
- 代码

```cj
public func itemFromPoint(hWnd: Option < HWND >, screenPos: Point): Option < Int32 >
```
<h3 id="func-itemFromPointOptionRgfHwndPoint">func itemFromPoint(Option<RgfHwnd>,Point)</h3>

获取点位菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|Option<RgfHwnd>|Rgf窗口句柄|
|screenPos|Point|点坐标|
- 返回

|描述|
|---|
|返回偏移量位置|
- 代码

```cj
public func itemFromPoint(hWnd: Option < RgfHwnd >, screenPos: Point): Option < Int32 >
```
<h3 id="func-itemFromPointOptionWinCorePoint">func itemFromPoint(Option<WinCore>,Point)</h3>

获取点位菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|win|Option<WinCore>|窗口类|
|screenPos|Point|点坐标|
- 返回

|描述|
|---|
|返回偏移量位置|
- 代码

```cj
public func itemFromPoint(win: Option < WinCore >, screenPos: Point): Option < Int32 >
```
<h3 id="func-release">func release()</h3>


- 代码

```cj
public func release(): Bool
```
<h3 id="func-removeUInt32Bool">func remove(UInt32,Bool)</h3>

移除指定项
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识或偏移量|
|useId|Bool|决定itemId参数是菜单ID还是偏移量|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func remove(itemId: UInt32, useId!: Bool = true): Bool
```
<h3 id="func-setAnyInt32">func set(Any,Int32)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|vAny|Any||
|vType|Int32||
- 代码

```cj
public func set(vAny: Any, vType: Int32): Bool
```
<h3 id="func-setDefaultItemUInt32Bool">func setDefaultItem(UInt32,Bool)</h3>

设置默认项
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID或偏移量|
|useId|Bool|使用ID还是偏移量|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setDefaultItem(itemId: UInt32, useId!: Bool = true): Bool
```
<h3 id="func-setInfoMenuInfo">func setInfo(MenuInfo)</h3>

设置 菜单 信息
- 参数

|名称|类型|描述|
|---|---|---|
|info|MenuInfo|菜单信息|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setInfo(info: MenuInfo): Bool
```
<h3 id="func-setItemInfoUInt32MenuItemInfoBool">func setItemInfo(UInt32,MenuItemInfo,Bool)</h3>

设置 菜单项信息
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单ID或偏移量|
|lpmi|MenuItemInfo|信息|
|useId|Bool|使用ID还是偏移量|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setItemInfo(itemId: UInt32, lpmi: MenuItemInfo, useId!: Bool = true): Bool
```
<h3 id="func-trackPopupINTINTHWNDMenuAlignHMenuAlignVMenuAnimationHMenuAnimationVMenuNotifyBool">func trackPopup(INT,INT,HWND,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool)</h3>

弹出菜单
- 参数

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
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func trackPopup(x: INT, y: INT, hWnd: HWND, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
<h3 id="func-trackPopupINTINTRgfHwndMenuAlignHMenuAlignVMenuAnimationHMenuAnimationVMenuNotifyBool">func trackPopup(INT,INT,RgfHwnd,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool)</h3>

弹出菜单
- 参数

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
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func trackPopup(x: INT, y: INT, hWnd: RgfHwnd, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
<h3 id="func-trackPopupINTINTWinCoreMenuAlignHMenuAlignVMenuAnimationHMenuAnimationVMenuNotifyBool">func trackPopup(INT,INT,WinCore,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool)</h3>

弹出菜单
- 参数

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
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func trackPopup(x: INT, y: INT, win: WinCore, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
<h3 id="func-trackPopupPointHWNDMenuAlignHMenuAlignVMenuAnimationHMenuAnimationVMenuNotifyBool">func trackPopup(Point,HWND,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool)</h3>

弹出菜单
- 参数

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
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func trackPopup(pos: Point, hWnd: HWND, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
<h3 id="func-trackPopupPointRgfHwndMenuAlignHMenuAlignVMenuAnimationHMenuAnimationVMenuNotifyBool">func trackPopup(Point,RgfHwnd,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool)</h3>

弹出菜单
- 参数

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
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func trackPopup(pos: Point, hWnd: RgfHwnd, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
<h3 id="func-trackPopupPointWinCoreMenuAlignHMenuAlignVMenuAnimationHMenuAnimationVMenuNotifyBool">func trackPopup(Point,WinCore,MenuAlignH,MenuAlignV,MenuAnimationH,MenuAnimationV,MenuNotify,Bool)</h3>

弹出菜单
- 参数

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
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func trackPopup(pos: Point, win: WinCore, horizontal!: MenuAlignH = MenuAlignH.Left, vertical!: MenuAlignV = MenuAlignV.Top, anmH!: MenuAnimationH = MenuAnimationH.None, anmV!: MenuAnimationV = MenuAnimationV.None, notify!: MenuNotify = MenuNotify.None, rButton!: Bool = false)
```
<h3 id="prop-menu-RgfMenu">prop menu: RgfMenu</h3>

获取菜单句柄
- 代码

```cj
public prop menu: RgfMenu
```
