# 枚举

<h2 id="enum-emhittest">enum EmHitTest</h2>

```cj
public enum EmHitTest
```
命中类型
<h3 id="func-=emhittest">func !=(EmHitTest)</h3>

```cj
public operator func !=(right: EmHitTest): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmHitTest||

<h3 id="func-==emhittest">func ==(EmHitTest)</h3>

```cj
public operator func ==(right: EmHitTest): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmHitTest||

<h3 id="func-e2numemhittest">func e2Num(EmHitTest)</h3>

```cj
public const static func e2Num(tk: EmHitTest): Int8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmHitTest||

<h3 id="func-num2eint8">func num2e(Int8)</h3>

```cj
public const static func num2e(num: Int8): EmHitTest
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|Int8||

<h3 id="border">Border</h3>

```cj
Border
```
在没有大小调整边框的窗口边框中
<h3 id="bottom">Bottom</h3>

```cj
Bottom
```
在可调整大小的窗口的下水平边框中（用户可以单击鼠标以垂直调整窗口大小）
<h3 id="bottomleft">BottomLeft</h3>

```cj
BottomLeft
```
在可调整大小的窗口的边框左下角（用户可以单击鼠标以对角线调整窗口大小）
<h3 id="bottomright">BottomRight</h3>

```cj
BottomRight
```
在可调整大小的窗口的边框右下角（用户可以单击鼠标以对角线调整窗口大小）
<h3 id="caption">Caption</h3>

```cj
Caption
```
在标题栏中
<h3 id="client">Client</h3>

```cj
Client
```
在工作区中
<h3 id="close">Close</h3>

```cj
Close
```
在“关闭”按钮中
<h3 id="error">Error</h3>

```cj
Error
```
在屏幕背景上或窗口之间的分割线上（与 NowHere 相同，只是 DefWindowProc 函数会生成系统蜂鸣音以指示错误）
<h3 id="growbox">Growbox</h3>

```cj
Growbox
```
在大小框中（与 SIZE 相同）
<h3 id="hscroll">HScroll</h3>

```cj
HScroll
```
在水平滚动条中
<h3 id="help">Help</h3>

```cj
Help
```
在“帮助”按钮中
<h3 id="left">Left</h3>

```cj
Left
```
在可调整大小的窗口的左边框中（用户可以单击鼠标以水平调整窗口大小）
<h3 id="maxbutton">MaxButton</h3>

```cj
MaxButton
```
在“最大化”按钮中
<h3 id="menu">Menu</h3>

```cj
Menu
```
在菜单中
<h3 id="minbutton">MinButton</h3>

```cj
MinButton
```
在“最小化”按钮中
<h3 id="nowhere">NowHere</h3>

```cj
NowHere
```
在屏幕背景上，或在窗口之间的分隔线上
<h3 id="right">Right</h3>

```cj
Right
```
在可调整大小的窗口的右左边框中（用户可以单击鼠标以水平调整窗口大小）
<h3 id="sysmenu">SysMenu</h3>

```cj
SysMenu
```
在窗口菜单或子窗口的关闭按钮中
<h3 id="top">Top</h3>

```cj
Top
```
在窗口的上水平边框中
<h3 id="topleft">TopLeft</h3>

```cj
TopLeft
```
在窗口边框的左上角
<h3 id="topright">TopRight</h3>

```cj
TopRight
```
在窗口边框的右上角
<h3 id="transparent">Transparent</h3>

```cj
Transparent
```
在同一线程当前由另一个窗口覆盖的窗口中（消息将发送到同一线程中的基础窗口，直到其中一个窗口返回不是 HTTRANSPARENT 的代码）
<h3 id="vscroll">VScroll</h3>

```cj
VScroll
```
在垂直滚动条中
