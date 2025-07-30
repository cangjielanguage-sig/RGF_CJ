# 类

<h2 id="class-EvInputLangChange">class EvInputLangChange</h2>

输入语言变更 - 事件参数
- 代码

```cj
public open class EvInputLangChange <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-charSet">let charSet</h3>


- 代码

```cj
public let charSet: UInt32
```
<h3 id="let-devHandle">let devHandle</h3>


- 代码

```cj
public let devHandle: UInt16
```
<h3 id="let-primaryLangId">let primaryLangId</h3>


- 代码

```cj
public let primaryLangId: UInt16
```
<h3 id="let-subLangId">let subLangId</h3>


- 代码

```cj
public let subLangId: UInt16
```
