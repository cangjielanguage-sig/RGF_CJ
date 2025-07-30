# 类

<h2 id="class-EvMDICreate">class EvMDICreate</h2>

多文档窗口创建 - 事件参数
- 代码

```cj
public open class EvMDICreate <: EvCore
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
<h3 id="var-cx">var cx</h3>


- 代码

```cj
public var cx: Int32
```
<h3 id="var-cy">var cy</h3>


- 代码

```cj
public var cy: Int32
```
<h3 id="var-owner">var owner</h3>


- 代码

```cj
public var owner: CPointer < Unit >
```
<h3 id="var-paramL">var paramL</h3>


- 代码

```cj
public var paramL: Int64
```
<h3 id="var-style">var style</h3>


- 代码

```cj
public var style: UInt32
```
<h3 id="var-szClass">var szClass</h3>


- 代码

```cj
public var szClass: String
```
<h3 id="var-szTitle">var szTitle</h3>


- 代码

```cj
public var szTitle: String
```
<h3 id="var-x">var x</h3>


- 代码

```cj
public var x: Int32
```
<h3 id="var-y">var y</h3>


- 代码

```cj
public var y: Int32
```
