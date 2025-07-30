# 类

<h2 id="class-EvMenuChar">class EvMenuChar</h2>

菜单字符处理 - 事件参数
> 当菜单处于活动状态且用户按下与任何助记键或快捷键都不对应的键时触发

- 代码

```cj
public open class EvMenuChar <: EvCore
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
<h3 id="let-char">let char</h3>

字符代码
- 代码

```cj
public let char: UInt32
```
<h3 id="let-flags">let flags</h3>

符号
- 代码

```cj
public let flags: UInt32
```
<h3 id="let-handle">let handle</h3>

菜单句柄
- 代码

```cj
public let handle: CPointer < Unit >
```
