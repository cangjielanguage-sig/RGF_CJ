# 类

<h2 id="class-evsettingchange">class EvSettingChange</h2>

```cj
public open class EvSettingChange <: EvCore
```
系统参数设置变更 - 事件参数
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

<h3 id="let-flags">let flags</h3>

```cj
public let flags: EmSpiFlags
```
要检索或设置的系统范围参数
<h3 id="let-section">let section</h3>

```cj
public let section: String
```

