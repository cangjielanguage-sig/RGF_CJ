# 枚举
## enum WinStyle
```cj
public enum WinStyle
```
窗口风格

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>与Win32窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-styles]</p>

### func \&\(WinStyle\)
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

### func \&\(UInt32\)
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

### func e2n\(WinStyle\)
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

### func n2e\(UInt32\)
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

### func \|\(WinStyle\)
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

### func \|\(UInt32\)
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

### Border
```cj
Border
```


### Caption
```cj
Caption
```


### Child
```cj
Child
```


### ClipChildren
```cj
ClipChildren
```


### ClipSiblings
```cj
ClipSiblings
```


### Disabled
```cj
Disabled
```


### DlgFrame
```cj
DlgFrame
```


### GroupOrMinimizeBox
```cj
GroupOrMinimizeBox
```


### HScroll
```cj
HScroll
```


### Maximize
```cj
Maximize
```


### Minimize
```cj
Minimize
```


### OverlappedWindow
```cj
OverlappedWindow
```


### Overlapped
```cj
Overlapped
```


### PopupWindow
```cj
PopupWindow
```


### Popup
```cj
Popup
```


### SysMenu
```cj
SysMenu
```


### TabStopOrMaximizeBox
```cj
TabStopOrMaximizeBox
```


### ThickFrame
```cj
ThickFrame
```


### VScroll
```cj
VScroll
```


### Visible
```cj
Visible
```


