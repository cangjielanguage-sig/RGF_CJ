# 类

<h2 id="class-evstylechange">class EvStyleChange</h2>

```cj
public open class EvStyleChange <: EvCore
```
窗口风格变更 - 事件参数
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

<h3 id="func-postprocess">func postProcess()</h3>

```cj
public func postProcess()
```


<h3 id="let-changeexstyle">let changeExStyle</h3>

```cj
public let changeExStyle: Bool
```
窗口扩展风格被更改
<h3 id="let-changestyle">let changeStyle</h3>

```cj
public let changeStyle: Bool
```
窗口风格被更改
<h3 id="var-stylenew">var styleNew</h3>

```cj
public var styleNew: UInt32
```
新风格
<h3 id="var-styleold">var styleOld</h3>

```cj
public var styleOld: UInt32
```
旧风格
