# 枚举
## enum WinClassStyle
```cj
public enum WinClassStyle
```
窗口类风格

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>与Win32窗口类风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-class-styles]</p>

### func \&\(WinClassStyle\)
```cj
public operator func &(right: WinClassStyle): UInt32
```
与运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|WinClassStyle|枚举|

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

### func e2n\(WinClassStyle\)
```cj
public const static func e2n(tk: WinClassStyle): UInt32
```
枚举类型转数值

参数: 

|名称|类型|描述|
|---|---|---|
|tk|WinClassStyle|枚举值|

返回: 

- 数值

### func n2e\(UInt32\)
```cj
public const static func n2e(num: UInt32): WinClassStyle
```
数值转枚举类型

参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt32|数值|

返回: 

- 枚举值

### func \|\(WinClassStyle\)
```cj
public operator func |(right: WinClassStyle): UInt32
```
或运算

参数: 

|名称|类型|描述|
|---|---|---|
|right|WinClassStyle|枚举|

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

### ByteAlignClient
```cj
ByteAlignClient
```


### ByteAlignWindow
```cj
ByteAlignWindow
```


### ClassDC
```cj
ClassDC
```


### DblClks
```cj
DblClks
```


### Default
```cj
Default
```


### DropShadow
```cj
DropShadow
```


### GlobalClass
```cj
GlobalClass
```


### HRedraw
```cj
HRedraw
```


### Ime
```cj
Ime
```


### NoClose
```cj
NoClose
```


### OwnDC
```cj
OwnDC
```


### ParentDC
```cj
ParentDC
```


### SaveBits
```cj
SaveBits
```


### VRedraw
```cj
VRedraw
```


