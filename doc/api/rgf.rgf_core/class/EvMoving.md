# 类

<h2 id="class-evmoving">class EvMoving</h2>

窗口正在移动 - 事件参数
- 代码

```cj
public open class EvMoving <: EvCore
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
<h3 id="func-postprocess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
```
<h3 id="var-rect">var rect</h3>


- 代码

```cj
public var rect: Rect
```
