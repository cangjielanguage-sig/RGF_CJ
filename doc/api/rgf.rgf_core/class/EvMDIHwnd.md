# 类

<h2 id="class-evmdihwnd">class EvMDIHwnd</h2>

多文档窗口句柄 - 事件参数
- 代码

```cj
public open class EvMDIHwnd <: EvCore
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
<h3 id="let-mdihwnd">let mdiHwnd</h3>


- 代码

```cj
public let mdiHwnd: RgfHwnd
```
