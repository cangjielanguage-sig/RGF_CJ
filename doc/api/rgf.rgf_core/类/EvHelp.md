# 类

<h2 id="class-evhelp">class EvHelp</h2>

```cj
public open class EvHelp <: EvCore
```
用户请求帮助 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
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


<h3 id="var-contextid">var contextId</h3>

```cj
public var contextId: UInt64
```

<h3 id="var-contexttype">var contextType</h3>

```cj
public var contextType: Int32
```

<h3 id="var-ctrlid">var ctrlId</h3>

```cj
public var ctrlId: Int32
```

<h3 id="var-itemhandle">var itemHandle</h3>

```cj
public var itemHandle: CPointer < Unit >
```

<h3 id="var-mousepos">var mousePos</h3>

```cj
public var mousePos: Point
```

<h3 id="var-size">var size</h3>

```cj
public var size: UInt32
```

