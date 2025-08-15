# 枚举

<h2 id="enum-emshow">enum EmShow</h2>

窗口可视状态
- 代码

```cj
public enum EmShow
```
<h3 id="func-=emshow">func !=(EmShow)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmShow||
- 代码

```cj
public operator func !=(right: EmShow): Bool
```
<h3 id="func-==emshow">func ==(EmShow)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmShow||
- 代码

```cj
public operator func ==(right: EmShow): Bool
```
<h3 id="func-e2numemshow">func e2Num(EmShow)</h3>

未定义
- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmShow||
- 代码

```cj
public const static func e2Num(tk: EmShow): UInt8
```
<h3 id="func-num2euint8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmShow
```
<h3 id="null">Null</h3>

正在还原窗口的所有者(父级)窗口。
- 代码

```cj
Null
```
<h3 id="otherunzoom">OtherUnzoom</h3>


- 代码

```cj
OtherUnzoom
```
<h3 id="otherzoom">OtherZoom</h3>

正在展示窗口，因为最大化窗口已还原或最小化。
- 代码

```cj
OtherZoom
```
<h3 id="parentclosing">ParentClosing</h3>

窗口正被已最大化的另一个窗口覆盖。
- 代码

```cj
ParentClosing
```
<h3 id="parentopening">ParentOpening</h3>

窗口的所有者(父级)窗口正在最小化。
- 代码

```cj
ParentOpening
```
