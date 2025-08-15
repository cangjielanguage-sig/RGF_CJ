# 类

<h2 id="class-evdrawitem">class EvDrawItem</h2>

单项绘制 - 事件参数
- 代码

```cj
public open class EvDrawItem <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="func-postprocess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
```
<h3 id="var-ctlid">var ctlID</h3>


- 代码

```cj
public var ctlID: UInt32
```
<h3 id="var-ctltype">var ctlType</h3>


- 代码

```cj
public var ctlType: UInt32
```
<h3 id="let-hdc">let hDC</h3>


- 代码

```cj
public let hDC: RgfHdc
```
<h3 id="let-hwnditem">let hwndItem</h3>


- 代码

```cj
public let hwndItem: RgfHwnd
```
<h3 id="let-id">let id</h3>


- 代码

```cj
public let id: UInt64
```
<h3 id="var-itemaction">var itemAction</h3>


- 代码

```cj
public var itemAction: UInt32
```
<h3 id="var-itemdata">var itemData</h3>


- 代码

```cj
public var itemData: UInt64
```
<h3 id="var-itemid">var itemID</h3>


- 代码

```cj
public var itemID: UInt32
```
<h3 id="var-itemstate">var itemState</h3>


- 代码

```cj
public var itemState: UInt32
```
<h3 id="var-rcitem">var rcItem</h3>


- 代码

```cj
public var rcItem: Rect = Rect()
```
