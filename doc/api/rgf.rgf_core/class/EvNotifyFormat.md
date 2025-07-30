# 类

<h2 id="class-EvNotifyFormat">class EvNotifyFormat</h2>

确定窗口接受 ANSI 或 Unicode 结构 - 事件参数
> 建议都采用 Unicode

- 代码

```cj
public open class EvNotifyFormat <: EvCore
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
<h3 id="let-command">let command</h3>


- 代码

```cj
public let command: EmNfCommand
```
<h3 id="let-hwnd">let hwnd</h3>


- 代码

```cj
public let hwnd: RgfHwnd
```
