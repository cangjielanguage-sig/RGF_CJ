# 类

<h2 id="class-evcreate">class EvCreate</h2>

创建窗口 - 事件参数
- 代码

```cj
public open class EvCreate <: EvCore
```
<h3 id="func-inituint32uint64int64">func init(UInt32,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-cx">let cx</h3>


- 代码

```cj
public let cx: Int32
```
<h3 id="let-cy">let cy</h3>


- 代码

```cj
public let cy: Int32
```
<h3 id="let-dwexstyle">let dwExStyle</h3>


- 代码

```cj
public let dwExStyle: UInt32
```
<h3 id="let-hwndparent">let hwndParent</h3>

public var lpCreateParams:LPVOID;
public var hInstance:HINSTANCE;
public var hMenu:HMENU;
- 代码

```cj
public let hwndParent: RgfHwnd
```
<h3 id="let-lpszclass">let lpszClass</h3>


- 代码

```cj
public let lpszClass: String
```
<h3 id="let-lpszname">let lpszName</h3>


- 代码

```cj
public let lpszName: String
```
<h3 id="let-style">let style</h3>


- 代码

```cj
public let style: Int32
```
<h3 id="let-x">let x</h3>


- 代码

```cj
public let x: Int32
```
<h3 id="let-y">let y</h3>


- 代码

```cj
public let y: Int32
```
