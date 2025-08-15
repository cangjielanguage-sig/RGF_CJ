# 枚举

<h2 id="enum-emnfcommand">enum EmNfCommand</h2>

通知类型
- 代码

```cj
public enum EmNfCommand
```
<h3 id="func-=emnfcommand">func !=(EmNfCommand)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmNfCommand||
- 代码

```cj
public operator func !=(right: EmNfCommand): Bool
```
<h3 id="func-==emnfcommand">func ==(EmNfCommand)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmNfCommand||
- 代码

```cj
public operator func ==(right: EmNfCommand): Bool
```
<h3 id="func-e2numemnfcommand">func e2Num(EmNfCommand)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmNfCommand||
- 代码

```cj
public const static func e2Num(tk: EmNfCommand): UInt8
```
<h3 id="func-num2euint8">func num2e(UInt8)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt8||
- 代码

```cj
public const static func num2e(num: UInt8): EmNfCommand
```
<h3 id="query">Query</h3>


- 代码

```cj
Query
```
<h3 id="requery">ReQuery</h3>


- 代码

```cj
ReQuery
```
<h3 id="unknow">Unknow</h3>


- 代码

```cj
Unknow
```
