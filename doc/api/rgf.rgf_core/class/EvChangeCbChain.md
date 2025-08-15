# 类

<h2 id="class-evchangecbchain">class EvChangeCbChain</h2>

变更剪贴板链 - 事件参数
- 代码

```cj
public open class EvChangeCbChain <: EvCore
```
<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>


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
<h3 id="let-hwnd">let hwnd</h3>


- 代码

```cj
public let hwnd: RgfHwnd
```
<h3 id="let-nexthwnd">let nextHwnd</h3>


- 代码

```cj
public let nextHwnd:?RgfHwnd
```
