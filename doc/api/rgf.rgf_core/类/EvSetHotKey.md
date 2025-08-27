# 类

<h2 id="class-evsethotkey">class EvSetHotKey</h2>

```cj
public open class EvSetHotKey <: EvCore
```
设置热键 - 事件参数
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
public init(wParam: UInt64, lParam: Int64)
```
Shift 键 是否按下

参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-alt">let alt</h3>

```cj
public let alt: Bool
```

<h3 id="let-control">let control</h3>

```cj
public let control: Bool
```
Alt 键 是否按下
<h3 id="let-ext">let ext</h3>

```cj
public let ext: Bool
```
Ctrl 键 是否按下
<h3 id="let-key">let key</h3>

```cj
public let key: EmKey
```

<h3 id="let-shift">let shift</h3>

```cj
public let shift: Bool
```
扩展 键 是否按下
