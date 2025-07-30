# 类

<h2 id="class-EvDrawItem">class EvDrawItem</h2>

单项绘制 - 事件参数
- 代码

```cj
public open class EvDrawItem <: EvCore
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
<h3 id="func-postProcess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
```
<h3 id="var-ctlID">var ctlID</h3>


- 代码

```cj
public var ctlID: UInt32
```
<h3 id="var-ctlType">var ctlType</h3>


- 代码

```cj
public var ctlType: UInt32
```
<h3 id="let-hDC">let hDC</h3>


- 代码

```cj
public let hDC: RgfHdc
```
<h3 id="let-hwndItem">let hwndItem</h3>


- 代码

```cj
public let hwndItem: RgfHwnd
```
<h3 id="let-id">let id</h3>


- 代码

```cj
public let id: UInt64
```
<h3 id="var-itemAction">var itemAction</h3>


- 代码

```cj
public var itemAction: UInt32
```
<h3 id="var-itemData">var itemData</h3>


- 代码

```cj
public var itemData: UInt64
```
<h3 id="var-itemID">var itemID</h3>


- 代码

```cj
public var itemID: UInt32
```
<h3 id="var-itemState">var itemState</h3>


- 代码

```cj
public var itemState: UInt32
```
<h3 id="var-rcItem">var rcItem</h3>


- 代码

```cj
public var rcItem: Rect = Rect()
```
