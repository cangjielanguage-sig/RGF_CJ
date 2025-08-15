# 类

<h2 id="class-evctlcolor">class EvCtlColor</h2>

更改组件色彩 - 事件参数
- 代码

```cj
public open class EvCtlColor <: EvCore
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
<h3 id="let-devcontext">let devContext</h3>

设备上下文
- 代码

```cj
public let devContext: RgfHdc
```
<h3 id="let-hwnd">let hwnd</h3>

相关控件句柄
- 代码

```cj
public let hwnd: RgfHwnd
```
