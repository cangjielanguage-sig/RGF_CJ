# 枚举

<h2 id="enum-WinClassStyle">enum WinClassStyle</h2>

窗口类风格
> 与Win32窗口类风格对应，可见(链接)[https://learn.microsoft.com/zh-cn/windows/win32/winmsg/window-class-styles]

- 代码

```cj
public enum WinClassStyle
```
<h3 id="func-WinClassStyle">func &(WinClassStyle)</h3>

与运算
- 参数

|名称|类型|描述|
|---|---|---|
|right|WinClassStyle|枚举|
- 返回

|描述|
|---|
|结果|
- 代码

```cj
public operator func &(right: WinClassStyle): UInt32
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
<h3 id="func-e2nWinClassStyle">func e2n(WinClassStyle)</h3>

枚举类型转数值
- 参数

|名称|类型|描述|
|---|---|---|
|tk|WinClassStyle|枚举值|
- 返回

|描述|
|---|
|数值|
- 代码

```cj
public const static func e2n(tk: WinClassStyle): UInt32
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
public const static func n2e(num: UInt32): WinClassStyle
```
<h3 id="func-WinClassStyle">func |(WinClassStyle)</h3>

或运算
- 参数

|名称|类型|描述|
|---|---|---|
|right|WinClassStyle|枚举|
- 返回

|描述|
|---|
|结果|
- 代码

```cj
public operator func |(right: WinClassStyle): UInt32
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
<h3 id="ByteAlignClient">ByteAlignClient</h3>


- 代码

```cj
ByteAlignClient
```
<h3 id="ByteAlignWindow">ByteAlignWindow</h3>


- 代码

```cj
ByteAlignWindow
```
<h3 id="ClassDC">ClassDC</h3>


- 代码

```cj
ClassDC
```
<h3 id="DblClks">DblClks</h3>


- 代码

```cj
DblClks
```
<h3 id="Default">Default</h3>


- 代码

```cj
Default
```
<h3 id="DropShadow">DropShadow</h3>


- 代码

```cj
DropShadow
```
<h3 id="GlobalClass">GlobalClass</h3>


- 代码

```cj
GlobalClass
```
<h3 id="HRedraw">HRedraw</h3>


- 代码

```cj
HRedraw
```
<h3 id="Ime">Ime</h3>


- 代码

```cj
Ime
```
<h3 id="NoClose">NoClose</h3>


- 代码

```cj
NoClose
```
<h3 id="OwnDC">OwnDC</h3>


- 代码

```cj
OwnDC
```
<h3 id="ParentDC">ParentDC</h3>


- 代码

```cj
ParentDC
```
<h3 id="SaveBits">SaveBits</h3>


- 代码

```cj
SaveBits
```
<h3 id="VRedraw">VRedraw</h3>


- 代码

```cj
VRedraw
```
