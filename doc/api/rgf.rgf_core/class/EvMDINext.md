# 类

<h2 id="class-EvMDINext">class EvMDINext</h2>

多文档窗口激活下一个或上一个子窗口 - 事件参数
- 代码

```cj
public open class EvMDINext <: EvCore
```
<h3 id="func-initUInt64Int64">func init(UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(wParam: UInt64, lParam: Int64)
```
<h3 id="let-lHwnd">let lHwnd</h3>


- 代码

```cj
public let lHwnd: RgfHwnd
```
<h3 id="let-wHwnd">let wHwnd</h3>


- 代码

```cj
public let wHwnd:?RgfHwnd
```
