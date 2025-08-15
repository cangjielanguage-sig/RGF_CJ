# 类

<h2 id="class-evcopydata">class EvCopyData</h2>

复制数据 - 事件参数
- 代码

```cj
public open class EvCopyData <: EvCore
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
<h3 id="var-cbdata">var cbData</h3>


- 代码

```cj
public var cbData: UInt32
```
<h3 id="var-dwdata">var dwData</h3>


- 代码

```cj
public var dwData: UInt64
```
<h3 id="var-lpdata">var lpData</h3>


- 代码

```cj
public var lpData: CPointer < Unit >
```
<h3 id="let-srchwnd">let srcHwnd</h3>


- 代码

```cj
public let srcHwnd: RgfHwnd
```
