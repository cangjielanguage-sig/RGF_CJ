# 类

<h2 id="class-evwindowposchange">class EvWindowPosChange</h2>

窗口位置变更 - 事件参数
- 代码

```cj
public open class EvWindowPosChange <: EvCore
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
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="func-postprocess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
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
<h3 id="var-flags">var flags</h3>


- 代码

```cj
public var flags: UInt32
```
<h3 id="let-hwnd">let hwnd</h3>


- 代码

```cj
public let hwnd: RgfHwnd
```
<h3 id="let-hwndinsertafter">let hwndInsertAfter</h3>


- 代码

```cj
public let hwndInsertAfter: RgfHwnd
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
