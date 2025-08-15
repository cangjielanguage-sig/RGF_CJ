# 类

<h2 id="class-evchar">class EvChar</h2>

输入字符 - 事件参数
- 代码

```cj
public open class EvChar <: EvCore
```
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-char">let char</h3>


- 代码

```cj
public let char: UInt32
```
<h3 id="let-flags">let flags</h3>


- 代码

```cj
public let flags: UInt32
```
<h3 id="let-repeatcount">let repeatCount</h3>


- 代码

```cj
public let repeatCount: UInt32
```
