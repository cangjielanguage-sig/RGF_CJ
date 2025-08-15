# 枚举

<h2 id="enum-emsizeedge">enum EmSizeEdge</h2>

尺寸变更边缘类型
- 代码

```cj
public enum EmSizeEdge
```
<h3 id="func-=emsizeedge">func !=(EmSizeEdge)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmSizeEdge||
- 代码

```cj
public operator func !=(right: EmSizeEdge): Bool
```
<h3 id="func-==emsizeedge">func ==(EmSizeEdge)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmSizeEdge||
- 代码

```cj
public operator func ==(right: EmSizeEdge): Bool
```
<h3 id="func-e2numemsizeedge">func e2Num(EmSizeEdge)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmSizeEdge||
- 代码

```cj
public const static func e2Num(tk: EmSizeEdge): UInt8
```
<h3 id="func-num2euint8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmSizeEdge
```
<h3 id="bottom">Bottom</h3>


- 代码

```cj
Bottom
```
<h3 id="bottomleft">BottomLeft</h3>


- 代码

```cj
BottomLeft
```
<h3 id="bottomright">BottomRight</h3>


- 代码

```cj
BottomRight
```
<h3 id="left">Left</h3>


- 代码

```cj
Left
```
<h3 id="right">Right</h3>


- 代码

```cj
Right
```
<h3 id="top">Top</h3>


- 代码

```cj
Top
```
<h3 id="topleft">TopLeft</h3>


- 代码

```cj
TopLeft
```
<h3 id="topright">TopRight</h3>


- 代码

```cj
TopRight
```
<h3 id="unknow">Unknow</h3>


- 代码

```cj
Unknow
```
