# 类

<h2 id="class-EvMenuGetObject">class EvMenuGetObject</h2>

菜单获取对象
- 代码

```cj
public open class EvMenuGetObject <: EvCore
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
public func postProcess()
```
<h3 id="var-dwFlags">var dwFlags</h3>


- 代码

```cj
public var dwFlags: UInt32
```
<h3 id="var-hmenu">var hmenu</h3>


- 代码

```cj
public var hmenu: CPointer < Unit >
```
<h3 id="var-pvObj">var pvObj</h3>


- 代码

```cj
public var pvObj: CPointer < Unit >
```
<h3 id="var-riid">var riid</h3>


- 代码

```cj
public var riid: CPointer < Unit >
```
<h3 id="var-uPos">var uPos</h3>


- 代码

```cj
public var uPos: UInt32
```
