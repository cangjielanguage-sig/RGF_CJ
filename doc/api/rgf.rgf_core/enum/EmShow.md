# 枚举

<h2 id="enum-emshow">enum EmShow</h2>

```cj
public enum EmShow
```
窗口可视状态
<h3 id="func-=emshow">func !=(EmShow)</h3>

```cj
public operator func !=(right: EmShow): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmShow||

<h3 id="func-==emshow">func ==(EmShow)</h3>

```cj
public operator func ==(right: EmShow): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmShow||

<h3 id="func-e2numemshow">func e2Num(EmShow)</h3>

```cj
public const static func e2Num(tk: EmShow): UInt8
```
未定义

参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmShow||

<h3 id="func-num2euint8">func num2e(UInt8)</h3>

```cj
public const static func num2e(num: UInt8): EmShow
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

<h3 id="null">Null</h3>

```cj
Null
```
正在还原窗口的所有者(父级)窗口。
<h3 id="otherunzoom">OtherUnzoom</h3>

```cj
OtherUnzoom
```

<h3 id="otherzoom">OtherZoom</h3>

```cj
OtherZoom
```
正在展示窗口，因为最大化窗口已还原或最小化。
<h3 id="parentclosing">ParentClosing</h3>

```cj
ParentClosing
```
窗口正被已最大化的另一个窗口覆盖。
<h3 id="parentopening">ParentOpening</h3>

```cj
ParentOpening
```
窗口的所有者(父级)窗口正在最小化。
