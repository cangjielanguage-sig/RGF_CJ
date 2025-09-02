# 枚举
## enum EmHitTest
```cj
public enum EmHitTest
```
命中类型

### func \!\=\(EmHitTest\)
```cj
public operator func !=(right: EmHitTest): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmHitTest||

### func \=\=\(EmHitTest\)
```cj
public operator func ==(right: EmHitTest): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmHitTest||

### func e2Num\(EmHitTest\)
```cj
public const static func e2Num(tk: EmHitTest): Int8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmHitTest||

### func num2e\(Int8\)
```cj
public const static func num2e(num: Int8): EmHitTest
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|Int8||

### Border
```cj
Border
```
在没有大小调整边框的窗口边框中

### BottomLeft
```cj
BottomLeft
```
在可调整大小的窗口的边框左下角（用户可以单击鼠标以对角线调整窗口大小）

### BottomRight
```cj
BottomRight
```
在可调整大小的窗口的边框右下角（用户可以单击鼠标以对角线调整窗口大小）

### Bottom
```cj
Bottom
```
在可调整大小的窗口的下水平边框中（用户可以单击鼠标以垂直调整窗口大小）

### Caption
```cj
Caption
```
在标题栏中

### Client
```cj
Client
```
在工作区中

### Close
```cj
Close
```
在“关闭”按钮中

### Error
```cj
Error
```
在屏幕背景上或窗口之间的分割线上（与 NowHere 相同，只是 DefWindowProc 函数会生成系统蜂鸣音以指示错误）

### Growbox
```cj
Growbox
```
在大小框中（与 SIZE 相同）

### HScroll
```cj
HScroll
```
在水平滚动条中

### Help
```cj
Help
```
在“帮助”按钮中

### Left
```cj
Left
```
在可调整大小的窗口的左边框中（用户可以单击鼠标以水平调整窗口大小）

### MaxButton
```cj
MaxButton
```
在“最大化”按钮中

### Menu
```cj
Menu
```
在菜单中

### MinButton
```cj
MinButton
```
在“最小化”按钮中

### NowHere
```cj
NowHere
```
在屏幕背景上，或在窗口之间的分隔线上

### Right
```cj
Right
```
在可调整大小的窗口的右左边框中（用户可以单击鼠标以水平调整窗口大小）

### SysMenu
```cj
SysMenu
```
在窗口菜单或子窗口的关闭按钮中

### TopLeft
```cj
TopLeft
```
在窗口边框的左上角

### TopRight
```cj
TopRight
```
在窗口边框的右上角

### Top
```cj
Top
```
在窗口的上水平边框中

### Transparent
```cj
Transparent
```
在同一线程当前由另一个窗口覆盖的窗口中（消息将发送到同一线程中的基础窗口，直到其中一个窗口返回不是 HTTRANSPARENT 的代码）

### VScroll
```cj
VScroll
```
在垂直滚动条中

