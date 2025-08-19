# 枚举

<h2 id="enum-emmouseactivate">enum EmMouseActivate</h2>

```cj
public enum EmMouseActivate
```
鼠标激活类型
<h3 id="func-=emmouseactivate">func !=(EmMouseActivate)</h3>

```cj
public operator func !=(right: EmMouseActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmMouseActivate||

<h3 id="func-==emmouseactivate">func ==(EmMouseActivate)</h3>

```cj
public operator func ==(right: EmMouseActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmMouseActivate||

<h3 id="func-e2numemmouseactivate">func e2Num(EmMouseActivate)</h3>

```cj
public const static func e2Num(tk: EmMouseActivate): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmMouseActivate||

<h3 id="func-num2euint8">func num2e(UInt8)</h3>

```cj
public const static func num2e(num: UInt8): EmMouseActivate
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

<h3 id="activate">Activate</h3>

```cj
Activate
```
激活窗口，并且不丢弃鼠标消息。
<h3 id="activateandeat">ActivateAndEat</h3>

```cj
ActivateAndEat
```
激活窗口，并丢弃鼠标消息。
<h3 id="noactivate">NoActivate</h3>

```cj
NoActivate
```
不激活窗口，并且不丢弃鼠标消息。
<h3 id="noactivateandeat">NoActivateAndEat</h3>

```cj
NoActivateAndEat
```
不激活窗口，但丢弃鼠标消息。
