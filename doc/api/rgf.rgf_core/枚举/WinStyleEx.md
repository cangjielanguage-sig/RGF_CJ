# 枚举
## enum WinStyleEx
```cj
public enum WinStyleEx
```
扩展窗口风格

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>与Win32扩展窗口风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/extended-window-styles]</p>

### func \&\(WinStyleEx\)
```cj
public operator func &(right: WinStyleEx): UInt32
```
与运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|WinStyleEx|枚举|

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

### func e2n\(WinStyleEx\)
```cj
public const static func e2n(tk: WinStyleEx): UInt32
```
枚举类型转数值

参数: 

|名称|类型|描述|
|---|---|---|
|tk|WinStyleEx|枚举值|

返回: 

- 数值

### func n2e\(UInt32\)
```cj
public const static func n2e(num: UInt32): WinStyleEx
```
数值转枚举类型

参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt32|数值|

返回: 

- 枚举值

### func \|\(WinStyleEx\)
```cj
public operator func |(right: WinStyleEx): UInt32
```
或运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|WinStyleEx|枚举|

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

### AcceptFiles
```cj
AcceptFiles
```


### AppWindow
```cj
AppWindow
```


### ClientEdge
```cj
ClientEdge
```


### Composited
```cj
Composited
```


### ContextHelp
```cj
ContextHelp
```


### ControlParent
```cj
ControlParent
```


### Default
```cj
Default
```


### DlgModalFrame
```cj
DlgModalFrame
```


### Layered
```cj
Layered
```


### LayoutRtl
```cj
LayoutRtl
```


### LeftScrollBar
```cj
LeftScrollBar
```


### MdiChild
```cj
MdiChild
```


### NoActivate
```cj
NoActivate
```


### NoInheritLayout
```cj
NoInheritLayout
```


### NoParentNotify
```cj
NoParentNotify
```


### NoRedirectionBitmap
```cj
NoRedirectionBitmap
```


### OverlappedWindow
```cj
OverlappedWindow
```


### PaletteWindow
```cj
PaletteWindow
```


### Right
```cj
Right
```


### RtlReading
```cj
RtlReading
```


### StaticEdge
```cj
StaticEdge
```


### ToolWindow
```cj
ToolWindow
```


### TopMost
```cj
TopMost
```


### Transparent
```cj
Transparent
```


### WindowEdge
```cj
WindowEdge
```


