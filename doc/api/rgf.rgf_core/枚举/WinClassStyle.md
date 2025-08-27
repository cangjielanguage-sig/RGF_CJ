# 枚举

<h2 id="enum-winclassstyle">enum WinClassStyle</h2>

```cj
public enum WinClassStyle
```
窗口类风格
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>与Win32窗口类风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-class-styles]</p>

<h3 id="func-winclassstyle">func &(WinClassStyle)</h3>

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

<h3 id="func-e2nwinclassstyle">func e2n(WinClassStyle)</h3>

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

<h3 id="func-n2euint32">func n2e(UInt32)</h3>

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

<h3 id="func-winclassstyle">func |(WinClassStyle)</h3>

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

<h3 id="bytealignclient">ByteAlignClient</h3>

```cj
ByteAlignClient
```

<h3 id="bytealignwindow">ByteAlignWindow</h3>

```cj
ByteAlignWindow
```

<h3 id="classdc">ClassDC</h3>

```cj
ClassDC
```

<h3 id="dblclks">DblClks</h3>

```cj
DblClks
```

<h3 id="default">Default</h3>

```cj
Default
```

<h3 id="dropshadow">DropShadow</h3>

```cj
DropShadow
```

<h3 id="globalclass">GlobalClass</h3>

```cj
GlobalClass
```

<h3 id="hredraw">HRedraw</h3>

```cj
HRedraw
```

<h3 id="ime">Ime</h3>

```cj
Ime
```

<h3 id="noclose">NoClose</h3>

```cj
NoClose
```

<h3 id="owndc">OwnDC</h3>

```cj
OwnDC
```

<h3 id="parentdc">ParentDC</h3>

```cj
ParentDC
```

<h3 id="savebits">SaveBits</h3>

```cj
SaveBits
```

<h3 id="vredraw">VRedraw</h3>

```cj
VRedraw
```

