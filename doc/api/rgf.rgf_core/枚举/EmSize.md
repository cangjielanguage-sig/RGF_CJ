# 枚举

<h2 id="enum-emsize">enum EmSize</h2>

```cj
public enum EmSize
```
尺寸变更类型
<h3 id="func-=emsize">func !=(EmSize)</h3>

```cj
public operator func !=(right: EmSize): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmSize||

<h3 id="func-==emsize">func ==(EmSize)</h3>

```cj
public operator func ==(right: EmSize): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmSize||

<h3 id="func-e2numemsize">func e2Num(EmSize)</h3>

```cj
public const static func e2Num(tk: EmSize): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmSize||

<h3 id="func-num2euint8">func num2e(UInt8)</h3>

```cj
public const static func num2e(num: UInt8): EmSize
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

<h3 id="maxhide">MaxHide</h3>

```cj
MaxHide
```
当其他一些窗口最大化时，消息将发送到所有弹出窗口。
<h3 id="maxshow">MaxShow</h3>

```cj
MaxShow
```
当其他一些窗口还原到其之前的大小时，消息将发送到所有弹出窗口。
<h3 id="maximized">Maximized</h3>

```cj
Maximized
```
窗口已最大化。
<h3 id="minimized">Minimized</h3>

```cj
Minimized
```
窗口已最小化。
<h3 id="restored">Restored</h3>

```cj
Restored
```
窗口已调整大小，但 Minimized 和 Maximized 值都不适用。
