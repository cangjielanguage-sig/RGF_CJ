# 类

<h2 id="class-evsize">class EvSize</h2>

窗口尺寸变更 - 事件参数
- 代码

```cj
public open class EvSize <: EvCore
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
<h3 id="let-height">let height</h3>


- 代码

```cj
public let height: Int32
```
<h3 id="let-state">let state</h3>


- 代码

```cj
public let state: EmSize
```
<h3 id="let-width">let width</h3>


- 代码

```cj
public let width: Int32
```
