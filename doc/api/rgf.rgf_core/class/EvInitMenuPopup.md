# 类

<h2 id="class-evinitmenupopup">class EvInitMenuPopup</h2>

初始化弹出式菜单 - 事件参数
- 代码

```cj
public open class EvInitMenuPopup <: EvCore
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
<h3 id="let-hwnd">let hwnd</h3>

要初始化的菜单的句柄
- 代码

```cj
public let hwnd: RgfHwnd
```
<h3 id="let-index">let index</h3>

菜单索引
- 代码

```cj
public let index: UInt32
```
<h3 id="let-sysmenu">let sysMenu</h3>

是否为系统菜单
- 代码

```cj
public let sysMenu: Bool
```
