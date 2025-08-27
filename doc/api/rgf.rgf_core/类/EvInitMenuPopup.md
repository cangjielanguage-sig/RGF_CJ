# 类

<h2 id="class-evinitmenupopup">class EvInitMenuPopup</h2>

```cj
public open class EvInitMenuPopup <: EvCore
```
初始化弹出式菜单 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd: RgfHwnd
```
要初始化的菜单的句柄
<h3 id="let-index">let index</h3>

```cj
public let index: UInt32
```
菜单索引
<h3 id="let-sysmenu">let sysMenu</h3>

```cj
public let sysMenu: Bool
```
是否为系统菜单
