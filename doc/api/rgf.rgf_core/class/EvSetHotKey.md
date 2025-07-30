# 类

<h2 id="class-EvSetHotKey">class EvSetHotKey</h2>

设置热键 - 事件参数
- 代码

```cj
public open class EvSetHotKey <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>

Shift 键 是否按下
- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-alt">let alt</h3>


- 代码

```cj
public let alt: Bool
```
<h3 id="let-control">let control</h3>

Alt 键 是否按下
- 代码

```cj
public let control: Bool
```
<h3 id="let-ext">let ext</h3>

Ctrl 键 是否按下
- 代码

```cj
public let ext: Bool
```
<h3 id="let-key">let key</h3>


- 代码

```cj
public let key: EmKey
```
<h3 id="let-shift">let shift</h3>

扩展 键 是否按下
- 代码

```cj
public let shift: Bool
```
