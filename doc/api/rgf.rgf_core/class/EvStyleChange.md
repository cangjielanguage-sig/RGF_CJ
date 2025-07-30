# 类

<h2 id="class-EvStyleChange">class EvStyleChange</h2>

窗口风格变更 - 事件参数
- 代码

```cj
public open class EvStyleChange <: EvCore
```
<h3 id="func-initUInt32UInt64Int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="func-postProcess">func postProcess()</h3>


- 代码

```cj
public func postProcess()
```
<h3 id="let-changeExStyle">let changeExStyle</h3>

窗口扩展风格被更改
- 代码

```cj
public let changeExStyle: Bool
```
<h3 id="let-changeStyle">let changeStyle</h3>

窗口风格被更改
- 代码

```cj
public let changeStyle: Bool
```
<h3 id="var-styleNew">var styleNew</h3>

新风格
- 代码

```cj
public var styleNew: UInt32
```
<h3 id="var-styleOld">var styleOld</h3>

旧风格
- 代码

```cj
public var styleOld: UInt32
```
