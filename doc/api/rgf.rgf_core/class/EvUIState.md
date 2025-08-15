# 类

<h2 id="class-evuistate">class EvUIState</h2>

修改用户界面状态 - 事件参数
- 代码

```cj
public open class EvUIState <: EvCore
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
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```
<h3 id="let-action">let action</h3>


- 代码

```cj
public let action: UInt32
```
<h3 id="let-uielement">let uiElement</h3>


- 代码

```cj
public let uiElement: UInt32
```
