# 类

<h2 id="class-evmdisetmenu">class EvMDISetMenu</h2>

多文档窗口设置菜单 - 事件参数
- 代码

```cj
public open class EvMDISetMenu <: EvCore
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
<h3 id="let-lhwnd">let lHwnd</h3>


- 代码

```cj
public let lHwnd: CPointer < Unit >
```
<h3 id="let-whwnd">let wHwnd</h3>


- 代码

```cj
public let wHwnd: CPointer < Unit >
```
