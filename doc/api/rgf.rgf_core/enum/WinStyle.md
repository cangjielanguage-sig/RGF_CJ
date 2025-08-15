# 枚举

<h2 id="enum-winstyle">enum WinStyle</h2>

窗口风格
> 与Win32窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-styles]

- 代码

```cj
public enum WinStyle
```
<h3 id="func-winstyle">func &(WinStyle)</h3>

与运算
- 参数

|名称|类型|描述|
|---|---|---|
|right|WinStyle|枚举|
- 返回

|描述|
|---|
|结果|
- 代码

```cj
public operator func &(right: WinStyle): UInt32
```
<h3 id="func-uint32">func &(UInt32)</h3>

与运算
- 参数

|名称|类型|描述|
|---|---|---|
|right|UInt32|数值|
- 返回

|描述|
|---|
|结果|
- 代码

```cj
public operator func &(right: UInt32): UInt32
```
<h3 id="func-e2nwinstyle">func e2n(WinStyle)</h3>

枚举类型转数值
- 参数

|名称|类型|描述|
|---|---|---|
|tk|WinStyle|枚举值|
- 返回

|描述|
|---|
|数值|
- 代码

```cj
public const static func e2n(tk: WinStyle): UInt32
```
<h3 id="func-n2euint32">func n2e(UInt32)</h3>

数值转枚举类型
- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt32|数值|
- 返回

|描述|
|---|
|枚举值|
- 代码

```cj
public const static func n2e(num: UInt32): WinStyle
```
<h3 id="func-winstyle">func |(WinStyle)</h3>

或运算
- 参数

|名称|类型|描述|
|---|---|---|
|right|WinStyle|枚举|
- 返回

|描述|
|---|
|结果|
- 代码

```cj
public operator func |(right: WinStyle): UInt32
```
<h3 id="func-uint32">func |(UInt32)</h3>

或运算
- 参数

|名称|类型|描述|
|---|---|---|
|right|UInt32|数值|
- 返回

|描述|
|---|
|结果|
- 代码

```cj
public operator func |(right: UInt32): UInt32
```
<h3 id="border">Border</h3>


- 代码

```cj
Border
```
<h3 id="caption">Caption</h3>


- 代码

```cj
Caption
```
<h3 id="child">Child</h3>


- 代码

```cj
Child
```
<h3 id="clipchildren">ClipChildren</h3>


- 代码

```cj
ClipChildren
```
<h3 id="clipsiblings">ClipSiblings</h3>


- 代码

```cj
ClipSiblings
```
<h3 id="disabled">Disabled</h3>


- 代码

```cj
Disabled
```
<h3 id="dlgframe">DlgFrame</h3>


- 代码

```cj
DlgFrame
```
<h3 id="grouporminimizebox">GroupOrMinimizeBox</h3>


- 代码

```cj
GroupOrMinimizeBox
```
<h3 id="hscroll">HScroll</h3>


- 代码

```cj
HScroll
```
<h3 id="maximize">Maximize</h3>


- 代码

```cj
Maximize
```
<h3 id="minimize">Minimize</h3>


- 代码

```cj
Minimize
```
<h3 id="overlapped">Overlapped</h3>


- 代码

```cj
Overlapped
```
<h3 id="overlappedwindow">OverlappedWindow</h3>


- 代码

```cj
OverlappedWindow
```
<h3 id="popup">Popup</h3>


- 代码

```cj
Popup
```
<h3 id="popupwindow">PopupWindow</h3>


- 代码

```cj
PopupWindow
```
<h3 id="sysmenu">SysMenu</h3>


- 代码

```cj
SysMenu
```
<h3 id="tabstopormaximizebox">TabStopOrMaximizeBox</h3>


- 代码

```cj
TabStopOrMaximizeBox
```
<h3 id="thickframe">ThickFrame</h3>


- 代码

```cj
ThickFrame
```
<h3 id="vscroll">VScroll</h3>


- 代码

```cj
VScroll
```
<h3 id="visible">Visible</h3>


- 代码

```cj
Visible
```
