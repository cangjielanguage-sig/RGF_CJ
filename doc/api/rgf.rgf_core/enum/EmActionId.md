# 枚举

<h2 id="enum-emactionid">enum EmActionId</h2>

动作类型
- 代码

```cj
public enum EmActionId
```
<h3 id="func-=emactionid">func !=(EmActionId)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmActionId||
- 代码

```cj
public operator func !=(right: EmActionId): Bool
```
<h3 id="func-==emactionid">func ==(EmActionId)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmActionId||
- 代码

```cj
public operator func ==(right: EmActionId): Bool
```
<h3 id="func-e2numemactionid">func e2Num(EmActionId)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmActionId||
- 代码

```cj
public const static func e2Num(tk: EmActionId): UInt8
```
<h3 id="func-num2euint8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmActionId
```
<h3 id="abort">Abort</h3>


- 代码

```cj
Abort
```
<h3 id="cancel">Cancel</h3>


- 代码

```cj
Cancel
```
<h3 id="close">Close</h3>


- 代码

```cj
Close
```
<h3 id="continue">Continue</h3>


- 代码

```cj
Continue
```
<h3 id="help">Help</h3>


- 代码

```cj
Help
```
<h3 id="ignore">Ignore</h3>


- 代码

```cj
Ignore
```
<h3 id="no">No</h3>


- 代码

```cj
No
```
<h3 id="ok">Ok</h3>


- 代码

```cj
Ok
```
<h3 id="retry">Retry</h3>


- 代码

```cj
Retry
```
<h3 id="tryagain">TryAgain</h3>


- 代码

```cj
TryAgain
```
<h3 id="unknow">Unknow</h3>


- 代码

```cj
Unknow
```
<h3 id="yes">Yes</h3>


- 代码

```cj
Yes
```
