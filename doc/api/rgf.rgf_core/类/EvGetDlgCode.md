# 类

<h2 id="class-evgetdlgcode">class EvGetDlgCode</h2>

```cj
public open class EvGetDlgCode <: EvCore
```
特殊键代码处理 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="func-postprocess">func postProcess()</h3>

```cj
public func postProcess()
```


<h3 id="let-key">let key</h3>

```cj
public let key: EmKey
```

<h3 id="var-msg">var msg</h3>

```cj
public var msg: Option < EvGetDlgCodeSubStruct >= Option < EvGetDlgCodeSubStruct >.None
```

