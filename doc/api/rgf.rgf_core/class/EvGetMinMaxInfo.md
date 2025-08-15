# 类

<h2 id="class-evgetminmaxinfo">class EvGetMinMaxInfo</h2>

窗口的大小或位置即将更改 - 事件参数
- 代码

```cj
public open class EvGetMinMaxInfo <: EvCore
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
<h3 id="var-ptmaxposition">var ptMaxPosition</h3>


- 代码

```cj
public var ptMaxPosition: Point
```
<h3 id="var-ptmaxsize">var ptMaxSize</h3>


- 代码

```cj
public var ptMaxSize: Point
```
<h3 id="var-ptmaxtracksize">var ptMaxTrackSize</h3>


- 代码

```cj
public var ptMaxTrackSize: Point
```
<h3 id="var-ptmintracksize">var ptMinTrackSize</h3>


- 代码

```cj
public var ptMinTrackSize: Point
```
<h3 id="var-ptreserved">var ptReserved</h3>


- 代码

```cj
public var ptReserved: Point
```
