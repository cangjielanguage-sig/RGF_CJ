# 枚举

<h2 id="enum-EmMenuCharRet">enum EmMenuCharRet</h2>

菜单字符处理结果
- 代码

```cj
public enum EmMenuCharRet
```
<h3 id="func-=EmMenuCharRet">func !=(EmMenuCharRet)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmMenuCharRet||
- 代码

```cj
public operator func !=(right: EmMenuCharRet): Bool
```
<h3 id="func-==EmMenuCharRet">func ==(EmMenuCharRet)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmMenuCharRet||
- 代码

```cj
public operator func ==(right: EmMenuCharRet): Bool
```
<h3 id="func-e2NumEmMenuCharRet">func e2Num(EmMenuCharRet)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmMenuCharRet||
- 代码

```cj
public const static func e2Num(tk: EmMenuCharRet): UInt8
```
<h3 id="func-num2eUInt8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmMenuCharRet
```
<h3 id="Close">Close</h3>


- 代码

```cj
Close
```
<h3 id="Execute">Execute</h3>


- 代码

```cj
Execute
```
<h3 id="Ignore">Ignore</h3>


- 代码

```cj
Ignore
```
<h3 id="Select">Select</h3>


- 代码

```cj
Select
```
