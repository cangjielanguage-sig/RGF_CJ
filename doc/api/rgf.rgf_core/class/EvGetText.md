# 类

<h2 id="class-EvGetText">class EvGetText</h2>

获取文本 - 事件参数
- 代码

```cj
public open class EvGetText <: EvCore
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
<h3 id="func-postProcessInt64">func postProcess(Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|input|Int64||
- 代码

```cj
public func postProcess(input: Int64): Int64
```
<h3 id="let-len">let len</h3>

请求的长度
- 代码

```cj
public let len: Int64
```
<h3 id="var-str">var str</h3>

置入的文本
- 代码

```cj
public var str: String
```
