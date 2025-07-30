# 类

<h2 id="class-EvInitDialog">class EvInitDialog</h2>

初始化对话框 - 事件参数
- 代码

```cj
public open class EvInitDialog <: EvCore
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
<h3 id="let-hwnd">let hwnd</h3>

控件的句柄，用于接收默认键盘焦点。 仅当对话框过程返回 TRUE 时，系统才会分配默认键盘焦点
- 代码

```cj
public let hwnd: RgfHwnd
```
