# 类

<h2 id="class-evinputlangchangerequest">class EvInputLangChangeRequest</h2>

输入语言变更请求 - 事件参数
- 代码

```cj
public open class EvInputLangChangeRequest <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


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
<h3 id="let-flags">let flags</h3>


- 代码

```cj
public let flags: UInt32
```
<h3 id="let-localeid">let localeId</h3>


- 代码

```cj
public let localeId: UInt32
```
