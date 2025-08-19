# 类

<h2 id="class-evinputlangchange">class EvInputLangChange</h2>

```cj
public open class EvInputLangChange <: EvCore
```
输入语言变更 - 事件参数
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

<h3 id="let-charset">let charSet</h3>

```cj
public let charSet: UInt32
```

<h3 id="let-devhandle">let devHandle</h3>

```cj
public let devHandle: UInt16
```

<h3 id="let-primarylangid">let primaryLangId</h3>

```cj
public let primaryLangId: UInt16
```

<h3 id="let-sublangid">let subLangId</h3>

```cj
public let subLangId: UInt16
```

