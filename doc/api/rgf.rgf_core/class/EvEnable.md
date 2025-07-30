# 类

<h2 id="class-EvEnable">class EvEnable</h2>

可用性变更 - 事件参数
- 代码

```cj
public open class EvEnable <: EvCore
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
<h3 id="let-enable">let enable</h3>

对象是已启用还是已禁用
- 代码

```cj
public let enable: Bool
```
