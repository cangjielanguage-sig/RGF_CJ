# 类

<h2 id="class-evnextmenu">class EvNextMenu</h2>

```cj
public open class EvNextMenu <: EvCore
```
下一个菜单项 - 事件参数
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


<h3 id="var-hmenuin">var hmenuIn</h3>

```cj
public var hmenuIn: CPointer < Unit >
```

<h3 id="var-hmenunext">var hmenuNext</h3>

```cj
public var hmenuNext: CPointer < Unit >
```

<h3 id="var-hwndnext">var hwndNext</h3>

```cj
public var hwndNext: RgfHwnd
```

<h3 id="let-key">let key</h3>

```cj
public let key: EmKey
```

