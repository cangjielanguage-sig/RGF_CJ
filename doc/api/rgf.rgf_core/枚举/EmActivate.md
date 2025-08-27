# 枚举

<h2 id="enum-emactivate">enum EmActivate</h2>

```cj
public enum EmActivate
```
窗口激活类型
<h3 id="func-=emactivate">func !=(EmActivate)</h3>

```cj
public operator func !=(right: EmActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmActivate||

<h3 id="func-==emactivate">func ==(EmActivate)</h3>

```cj
public operator func ==(right: EmActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmActivate||

<h3 id="func-e2numemactivate">func e2Num(EmActivate)</h3>

```cj
public const static func e2Num(tk: EmActivate): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmActivate||

<h3 id="func-num2euint8">func num2e(UInt8)</h3>

```cj
public const static func num2e(num: UInt8): EmActivate
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

<h3 id="active">Active</h3>

```cj
Active
```
正在通过除鼠标单击以外的某种方法激活窗口（例如，通过使用键盘接口选择窗口）。
<h3 id="clickactive">ClickActive</h3>

```cj
ClickActive
```
正在通过鼠标单击激活窗口。
<h3 id="inactive">InActive</h3>

```cj
InActive
```
正在停用窗口。
