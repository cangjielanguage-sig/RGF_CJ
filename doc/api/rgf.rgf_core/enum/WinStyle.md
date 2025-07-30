# 枚举

<h2 id="enum-WinStyle">enum WinStyle</h2>

窗口风格
> 与Win32窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-styles]

- 代码

```cj
public enum WinStyle
```
<h3 id="func-WinStyle">func &(WinStyle)</h3>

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
<h3 id="func-UInt32">func &(UInt32)</h3>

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
<h3 id="func-e2nWinStyle">func e2n(WinStyle)</h3>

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
<h3 id="func-n2eUInt32">func n2e(UInt32)</h3>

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
<h3 id="func-WinStyle">func |(WinStyle)</h3>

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
<h3 id="func-UInt32">func |(UInt32)</h3>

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
<h3 id="Border">Border</h3>


- 代码

```cj
Border
```
<h3 id="Caption">Caption</h3>


- 代码

```cj
Caption
```
<h3 id="Child">Child</h3>


- 代码

```cj
Child
```
<h3 id="ClipChildren">ClipChildren</h3>


- 代码

```cj
ClipChildren
```
<h3 id="ClipSiblings">ClipSiblings</h3>


- 代码

```cj
ClipSiblings
```
<h3 id="Disabled">Disabled</h3>


- 代码

```cj
Disabled
```
<h3 id="DlgFrame">DlgFrame</h3>


- 代码

```cj
DlgFrame
```
<h3 id="GroupOrMinimizeBox">GroupOrMinimizeBox</h3>


- 代码

```cj
GroupOrMinimizeBox
```
<h3 id="HScroll">HScroll</h3>


- 代码

```cj
HScroll
```
<h3 id="Maximize">Maximize</h3>


- 代码

```cj
Maximize
```
<h3 id="Minimize">Minimize</h3>


- 代码

```cj
Minimize
```
<h3 id="Overlapped">Overlapped</h3>


- 代码

```cj
Overlapped
```
<h3 id="OverlappedWindow">OverlappedWindow</h3>


- 代码

```cj
OverlappedWindow
```
<h3 id="Popup">Popup</h3>


- 代码

```cj
Popup
```
<h3 id="PopupWindow">PopupWindow</h3>


- 代码

```cj
PopupWindow
```
<h3 id="SysMenu">SysMenu</h3>


- 代码

```cj
SysMenu
```
<h3 id="TabStopOrMaximizeBox">TabStopOrMaximizeBox</h3>


- 代码

```cj
TabStopOrMaximizeBox
```
<h3 id="ThickFrame">ThickFrame</h3>


- 代码

```cj
ThickFrame
```
<h3 id="VScroll">VScroll</h3>


- 代码

```cj
VScroll
```
<h3 id="Visible">Visible</h3>


- 代码

```cj
Visible
```
