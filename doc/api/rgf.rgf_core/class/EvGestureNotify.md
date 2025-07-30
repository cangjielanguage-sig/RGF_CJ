# 类

<h2 id="class-EvGestureNotify">class EvGestureNotify</h2>

手势触控通知 - 事件参数
- 代码

```cj
public open class EvGestureNotify <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>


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
<h3 id="func-postProcess">func postProcess()</h3>


- 代码

```cj
@OverflowWrapping
public func postProcess()
```
<h3 id="var-cbSize">var cbSize</h3>


- 代码

```cj
public var cbSize: UInt32
```
<h3 id="var-dwFlags">var dwFlags</h3>


- 代码

```cj
public var dwFlags: UInt32
```
<h3 id="var-dwInstanceID">var dwInstanceID</h3>


- 代码

```cj
public var dwInstanceID: UInt32
```
<h3 id="var-hwndTarget">var hwndTarget</h3>


- 代码

```cj
public var hwndTarget: RgfHwnd
```
<h3 id="var-ptsLocation">var ptsLocation</h3>


- 代码

```cj
public var ptsLocation: Point
```
