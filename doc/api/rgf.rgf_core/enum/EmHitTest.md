# 枚举

<h2 id="enum-emhittest">enum EmHitTest</h2>

命中类型
- 代码

```cj
public enum EmHitTest
```
<h3 id="func-=emhittest">func !=(EmHitTest)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmHitTest||
- 代码

```cj
public operator func !=(right: EmHitTest): Bool
```
<h3 id="func-==emhittest">func ==(EmHitTest)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmHitTest||
- 代码

```cj
public operator func ==(right: EmHitTest): Bool
```
<h3 id="func-e2numemhittest">func e2Num(EmHitTest)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmHitTest||
- 代码

```cj
public const static func e2Num(tk: EmHitTest): Int8
```
<h3 id="func-num2eint8">func num2e(Int8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|Int8||
- 代码

```cj
public const static func num2e(num: Int8): EmHitTest
```
<h3 id="border">Border</h3>

在没有大小调整边框的窗口边框中
- 代码

```cj
Border
```
<h3 id="bottom">Bottom</h3>

在可调整大小的窗口的下水平边框中（用户可以单击鼠标以垂直调整窗口大小）
- 代码

```cj
Bottom
```
<h3 id="bottomleft">BottomLeft</h3>

在可调整大小的窗口的边框左下角（用户可以单击鼠标以对角线调整窗口大小）
- 代码

```cj
BottomLeft
```
<h3 id="bottomright">BottomRight</h3>

在可调整大小的窗口的边框右下角（用户可以单击鼠标以对角线调整窗口大小）
- 代码

```cj
BottomRight
```
<h3 id="caption">Caption</h3>

在标题栏中
- 代码

```cj
Caption
```
<h3 id="client">Client</h3>

在工作区中
- 代码

```cj
Client
```
<h3 id="close">Close</h3>

在“关闭”按钮中
- 代码

```cj
Close
```
<h3 id="error">Error</h3>

在屏幕背景上或窗口之间的分割线上（与 NowHere 相同，只是 DefWindowProc 函数会生成系统蜂鸣音以指示错误）
- 代码

```cj
Error
```
<h3 id="growbox">Growbox</h3>

在大小框中（与 SIZE 相同）
- 代码

```cj
Growbox
```
<h3 id="hscroll">HScroll</h3>

在水平滚动条中
- 代码

```cj
HScroll
```
<h3 id="help">Help</h3>

在“帮助”按钮中
- 代码

```cj
Help
```
<h3 id="left">Left</h3>

在可调整大小的窗口的左边框中（用户可以单击鼠标以水平调整窗口大小）
- 代码

```cj
Left
```
<h3 id="maxbutton">MaxButton</h3>

在“最大化”按钮中
- 代码

```cj
MaxButton
```
<h3 id="menu">Menu</h3>

在菜单中
- 代码

```cj
Menu
```
<h3 id="minbutton">MinButton</h3>

在“最小化”按钮中
- 代码

```cj
MinButton
```
<h3 id="nowhere">NowHere</h3>

在屏幕背景上，或在窗口之间的分隔线上
- 代码

```cj
NowHere
```
<h3 id="right">Right</h3>

在可调整大小的窗口的右左边框中（用户可以单击鼠标以水平调整窗口大小）
- 代码

```cj
Right
```
<h3 id="sysmenu">SysMenu</h3>

在窗口菜单或子窗口的关闭按钮中
- 代码

```cj
SysMenu
```
<h3 id="top">Top</h3>

在窗口的上水平边框中
- 代码

```cj
Top
```
<h3 id="topleft">TopLeft</h3>

在窗口边框的左上角
- 代码

```cj
TopLeft
```
<h3 id="topright">TopRight</h3>

在窗口边框的右上角
- 代码

```cj
TopRight
```
<h3 id="transparent">Transparent</h3>

在同一线程当前由另一个窗口覆盖的窗口中（消息将发送到同一线程中的基础窗口，直到其中一个窗口返回不是 HTTRANSPARENT 的代码）
- 代码

```cj
Transparent
```
<h3 id="vscroll">VScroll</h3>

在垂直滚动条中
- 代码

```cj
VScroll
```
