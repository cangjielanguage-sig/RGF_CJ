# 枚举

<h2 id="enum-EmMouseActivate">enum EmMouseActivate</h2>

鼠标激活类型
- 代码

```cj
public enum EmMouseActivate
```
<h3 id="func-=EmMouseActivate">func !=(EmMouseActivate)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmMouseActivate||
- 代码

```cj
public operator func !=(right: EmMouseActivate): Bool
```
<h3 id="func-==EmMouseActivate">func ==(EmMouseActivate)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmMouseActivate||
- 代码

```cj
public operator func ==(right: EmMouseActivate): Bool
```
<h3 id="func-e2NumEmMouseActivate">func e2Num(EmMouseActivate)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmMouseActivate||
- 代码

```cj
public const static func e2Num(tk: EmMouseActivate): UInt8
```
<h3 id="func-num2eUInt8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmMouseActivate
```
<h3 id="Activate">Activate</h3>

激活窗口，并且不丢弃鼠标消息。
- 代码

```cj
Activate
```
<h3 id="ActivateAndEat">ActivateAndEat</h3>

激活窗口，并丢弃鼠标消息。
- 代码

```cj
ActivateAndEat
```
<h3 id="NoActivate">NoActivate</h3>

不激活窗口，并且不丢弃鼠标消息。
- 代码

```cj
NoActivate
```
<h3 id="NoActivateAndEat">NoActivateAndEat</h3>

不激活窗口，但丢弃鼠标消息。
- 代码

```cj
NoActivateAndEat
```
