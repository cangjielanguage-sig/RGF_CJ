# 类

<h2 id="class-EvGetObject">class EvGetObject</h2>

获取对象 - 事件参数
- 代码

```cj
public open class EvGetObject <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-flags">let flags</h3>

相关标志
- 代码

```cj
public let flags: UInt64
```
<h3 id="let-objId">let objId</h3>

对象标识
- 代码

```cj
public let objId: Int64
```
