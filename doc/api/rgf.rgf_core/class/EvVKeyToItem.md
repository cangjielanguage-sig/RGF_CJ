# 类

<h2 id="class-evvkeytoitem">class EvVKeyToItem</h2>

按下键跳转到指定项 - 事件参数
- 代码

```cj
public open class EvVKeyToItem <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-index">let index</h3>


- 代码

```cj
public let index: UInt32
```
<h3 id="let-key">let key</h3>


- 代码

```cj
public let key: EmKey
```
<h3 id="let-listbox">let listBox</h3>


- 代码

```cj
public let listBox: RgfHwnd
```
