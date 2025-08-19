# 类

<h2 id="class-evgettext">class EvGetText</h2>

```cj
public open class EvGetText <: EvCore
```
获取文本 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="func-postprocessint64">func postProcess(Int64)</h3>

```cj
public func postProcess(input: Int64): Int64
```


参数: 

|名称|类型|描述|
|---|---|---|
|input|Int64||

<h3 id="let-len">let len</h3>

```cj
public let len: Int64
```
请求的长度
<h3 id="var-str">var str</h3>

```cj
public var str: String
```
置入的文本
