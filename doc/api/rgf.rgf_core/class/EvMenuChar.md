# 类

<h2 id="class-evmenuchar">class EvMenuChar</h2>

```cj
public open class EvMenuChar <: EvCore
```
菜单字符处理 - 事件参数
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当菜单处于活动状态且用户按下与任何助记键或快捷键都不对应的键时触发</p>

<h3 id="func-inituint64int64">func init(UInt64,Int64)</h3>

```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

<h3 id="let-char">let char</h3>

```cj
public let char: UInt32
```
字符代码
<h3 id="let-flags">let flags</h3>

```cj
public let flags: UInt32
```
符号
<h3 id="let-handle">let handle</h3>

```cj
public let handle: CPointer < Unit >
```
菜单句柄
