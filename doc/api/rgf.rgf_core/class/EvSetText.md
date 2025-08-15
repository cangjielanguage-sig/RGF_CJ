# 类

<h2 id="class-evsettext">class EvSetText</h2>

设置文本 - 事件参数
- 代码

```cj
public open class EvSetText <: EvCore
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
<h3 id="let-str">let str</h3>

窗口文本
- 代码

```cj
public let str: String
```
