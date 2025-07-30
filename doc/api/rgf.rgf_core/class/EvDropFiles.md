# 类

<h2 id="class-EvDropFiles">class EvDropFiles</h2>

窗口拖放文件 - 事件参数
- 代码

```cj
public open class EvDropFiles <: EvCore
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
<h3 id="let-hDropInfo">let hDropInfo</h3>


- 代码

```cj
public let hDropInfo: CPointer < Unit >
```
