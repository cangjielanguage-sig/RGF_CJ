# 枚举

<h2 id="enum-emsize">enum EmSize</h2>

尺寸变更类型
- 代码

```cj
public enum EmSize
```
<h3 id="func-=emsize">func !=(EmSize)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmSize||
- 代码

```cj
public operator func !=(right: EmSize): Bool
```
<h3 id="func-==emsize">func ==(EmSize)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmSize||
- 代码

```cj
public operator func ==(right: EmSize): Bool
```
<h3 id="func-e2numemsize">func e2Num(EmSize)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmSize||
- 代码

```cj
public const static func e2Num(tk: EmSize): UInt8
```
<h3 id="func-num2euint8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmSize
```
<h3 id="maxhide">MaxHide</h3>

当其他一些窗口最大化时，消息将发送到所有弹出窗口。
- 代码

```cj
MaxHide
```
<h3 id="maxshow">MaxShow</h3>

当其他一些窗口还原到其之前的大小时，消息将发送到所有弹出窗口。
- 代码

```cj
MaxShow
```
<h3 id="maximized">Maximized</h3>

窗口已最大化。
- 代码

```cj
Maximized
```
<h3 id="minimized">Minimized</h3>

窗口已最小化。
- 代码

```cj
Minimized
```
<h3 id="restored">Restored</h3>

窗口已调整大小，但 Minimized 和 Maximized 值都不适用。
- 代码

```cj
Restored
```
