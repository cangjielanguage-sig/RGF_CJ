# 类

<h2 id="class-evprint">class EvPrint</h2>

打印 - 事件参数
- 代码

```cj
public open class EvPrint <: EvCore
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
<h3 id="let-flags">let flags</h3>


- 代码

```cj
public let flags: UInt32
```
<h3 id="let-hdc">let hdc</h3>


- 代码

```cj
public let hdc: RgfHdc
```
