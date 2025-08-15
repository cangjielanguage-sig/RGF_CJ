# 类

<h2 id="class-winmenu">class WinMenu</h2>

窗口菜单栏
- 代码

```cj
public open class WinMenu <: Menu
```
<h3 id="func-creatergfhwnd">func create(RgfHwnd)</h3>

创建窗口菜单
- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|Rgf窗口句柄|
- 返回

|描述|
|---|
|是否成功创建|
- 代码

```cj
public func create(hwnd: RgfHwnd): Bool
```
<h3 id="func-createhwnd">func create(HWND)</h3>

创建窗口菜单
- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|HWND|窗口句柄|
- 返回

|描述|
|---|
|是否成功创建|
- 代码

```cj
public func create(hwnd: HWND): Bool
```
<h3 id="func-createwincore">func create(WinCore)</h3>

创建窗口菜单
- 参数

|名称|类型|描述|
|---|---|---|
|win|WinCore|窗口类|
- 返回

|描述|
|---|
|是否成功创建|
- 代码

```cj
public func create(win: WinCore): Bool
```
<h3 id="func-createpopup">func createPopup()</h3>

创建弹出式菜单
- 返回

|描述|
|---|
|Menu 菜单类|
- 代码

```cj
public static func createPopup(): Menu
```
<h3 id="func-drawbar">func drawBar()</h3>

重绘菜单栏
- 返回

|描述|
|---|
|Bool 是否成功重绘|
- 代码

```cj
public func drawBar(): Bool
```
<h3 id="func-getitemrectuint32">func getItemRect(UInt32)</h3>

获取菜单项矩形
- 参数

|名称|类型|描述|
|---|---|---|
|itemPos|UInt32|菜单项偏移量|
- 返回

|描述|
|---|
|返回矩形|
- 代码

```cj
public func getItemRect(itemPos: UInt32): Option < Rect >
```
<h3 id="func-getsystemrgfhwndbool">func getSystem(RgfHwnd,Bool)</h3>

获取窗口系统菜单
- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd|Rgf窗口句柄|
|revert|Bool|是否为还原|
- 返回

|描述|
|---|
|非还原态返回菜单操作类|
- 代码

```cj
public static func getSystem(hwnd: RgfHwnd, revert: Bool): Option < Menu >
```
<h3 id="func-getsystemhwndbool">func getSystem(HWND,Bool)</h3>

获取窗口系统菜单
- 参数

|名称|类型|描述|
|---|---|---|
|hWnd|HWND||
|revert|Bool|是否为还原|
- 返回

|描述|
|---|
|非还原态返回菜单操作类|
- 代码

```cj
public static func getSystem(hWnd: HWND, revert: Bool): Option < Menu >
```
<h3 id="func-getsystemwincorebool">func getSystem(WinCore,Bool)</h3>

获取窗口系统菜单
- 参数

|名称|类型|描述|
|---|---|---|
|win|WinCore|窗口类|
|revert|Bool|是否为还原|
- 返回

|描述|
|---|
|非还原态返回菜单操作类|
- 代码

```cj
public static func getSystem(win: WinCore, revert: Bool): Option < Menu >
```
<h3 id="func-hiliteitemuint32boolbool">func hiliteItem(UInt32,Bool,Bool)</h3>

突出显示菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|itemId|UInt32|菜单标识或偏移量|
|hilite|Bool|是否突出显示|
|useId|Bool|决定itemId参数是菜单ID还是偏移量|
- 返回

|描述|
|---|
|Bool 是否设置成功|
- 代码

```cj
public func hiliteItem(itemId: UInt32, hilite: Bool, useId!: Bool = true): Bool
```
<h3 id="func-itemfrompointpoint">func itemFromPoint(Point)</h3>

获取点位菜单项
- 参数

|名称|类型|描述|
|---|---|---|
|screenPos|Point|点坐标|
- 返回

|描述|
|---|
|返回偏移量位置|
- 代码

```cj
public func itemFromPoint(screenPos: Point): Option < Int32 >
```
