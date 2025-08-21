# 枚举

<h2 id="enum-winstyle">enum WinStyle</h2>

```cj
public enum WinStyle
```
窗口风格
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>与Win32窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-styles]</p>

<h3 id="func-winstyle">func &(WinStyle)</h3>

```cj
public operator func &(right: WinStyle): UInt32
```
与运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|WinStyle|枚举|

返回: 

- 结果

<h3 id="func-uint32">func &(UInt32)</h3>

```cj
public operator func &(right: UInt32): UInt32
```
与运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|UInt32|数值|

返回: 

- 结果

<h3 id="func-e2nwinstyle">func e2n(WinStyle)</h3>

```cj
public const static func e2n(tk: WinStyle): UInt32
```
枚举类型转数值

参数: 

|名称|类型|描述|
|---|---|---|
|tk|WinStyle|枚举值|

返回: 

- 数值

<h3 id="func-n2euint32">func n2e(UInt32)</h3>

```cj
public const static func n2e(num: UInt32): WinStyle
```
数值转枚举类型

参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt32|数值|

返回: 

- 枚举值

<h3 id="func-winstyle">func |(WinStyle)</h3>

```cj
public operator func |(right: WinStyle): UInt32
```
或运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|WinStyle|枚举|

返回: 

- 结果

<h3 id="func-uint32">func |(UInt32)</h3>

```cj
public operator func |(right: UInt32): UInt32
```
或运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|UInt32|数值|

返回: 

- 结果

<h3 id="border">Border</h3>

```cj
Border
```

<h3 id="caption">Caption</h3>

```cj
Caption
```

<h3 id="child">Child</h3>

```cj
Child
```

<h3 id="clipchildren">ClipChildren</h3>

```cj
ClipChildren
```

<h3 id="clipsiblings">ClipSiblings</h3>

```cj
ClipSiblings
```

<h3 id="disabled">Disabled</h3>

```cj
Disabled
```

<h3 id="dlgframe">DlgFrame</h3>

```cj
DlgFrame
```

<h3 id="grouporminimizebox">GroupOrMinimizeBox</h3>

```cj
GroupOrMinimizeBox
```

<h3 id="hscroll">HScroll</h3>

```cj
HScroll
```

<h3 id="maximize">Maximize</h3>

```cj
Maximize
```

<h3 id="minimize">Minimize</h3>

```cj
Minimize
```

<h3 id="overlapped">Overlapped</h3>

```cj
Overlapped
```

<h3 id="overlappedwindow">OverlappedWindow</h3>

```cj
OverlappedWindow
```

<h3 id="popup">Popup</h3>

```cj
Popup
```

<h3 id="popupwindow">PopupWindow</h3>

```cj
PopupWindow
```

<h3 id="sysmenu">SysMenu</h3>

```cj
SysMenu
```

<h3 id="tabstopormaximizebox">TabStopOrMaximizeBox</h3>

```cj
TabStopOrMaximizeBox
```

<h3 id="thickframe">ThickFrame</h3>

```cj
ThickFrame
```

<h3 id="vscroll">VScroll</h3>

```cj
VScroll
```

<h3 id="visible">Visible</h3>

```cj
Visible
```

