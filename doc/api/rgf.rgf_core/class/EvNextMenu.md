# 类

<h2 id="class-EvNextMenu">class EvNextMenu</h2>

下一个菜单项 - 事件参数
- 代码

```cj
public open class EvNextMenu <: EvCore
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
<h3 id="var-hmenuIn">var hmenuIn</h3>


- 代码

```cj
public var hmenuIn: CPointer < Unit >
```
<h3 id="var-hmenuNext">var hmenuNext</h3>


- 代码

```cj
public var hmenuNext: CPointer < Unit >
```
<h3 id="var-hwndNext">var hwndNext</h3>


- 代码

```cj
public var hwndNext: RgfHwnd
```
<h3 id="let-key">let key</h3>


- 代码

```cj
public let key: EmKey
```
