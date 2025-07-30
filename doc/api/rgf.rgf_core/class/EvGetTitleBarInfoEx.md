# 类

<h2 id="class-EvGetTitleBarInfoEx">class EvGetTitleBarInfoEx</h2>

扩展标题栏信息 - 事件参数
- 代码

```cj
public open class EvGetTitleBarInfoEx <: EvCore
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
<h3 id="var-rect">var rect</h3>


- 代码

```cj
public var rect: Array < Rect >
```
<h3 id="var-state">var state</h3>


- 代码

```cj
public var state: Array < UInt32 >
```
<h3 id="var-titleBar">var titleBar</h3>


- 代码

```cj
public var titleBar: Rect
```
