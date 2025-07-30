# 类

<h2 id="class-EvHotKey">class EvHotKey</h2>

热键触发 - 事件参数
- 代码

```cj
public open class EvHotKey <: EvCore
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
<h3 id="let-hotKeyId">let hotKeyId</h3>


- 代码

```cj
public let hotKeyId: EmHotKeyId
```
<h3 id="let-key">let key</h3>


- 代码

```cj
public let key: EmKey
```
<h3 id="let-keyFlags">let keyFlags</h3>


- 代码

```cj
public let keyFlags: UInt32
```
