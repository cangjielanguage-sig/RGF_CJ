# 类

<h2 id="class-EvNcPaint">class EvNcPaint</h2>

非客户区绘制 - 事件参数
- 代码

```cj
public open class EvNcPaint <: EvCore
```
<h3 id="func-initRgfHwndUInt64Int64">func init(RgfHwnd,UInt64,Int64)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd||
|wParam|UInt64||
|lParam|Int64||
- 代码

```cj
public init(hwnd: RgfHwnd, wParam: UInt64, lParam: Int64)
```
<h3 id="func-postProcessRgfHwnd">func postProcess(RgfHwnd)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd||
- 代码

```cj
public func postProcess(hwnd: RgfHwnd)
```
<h3 id="let-hdc">let hdc</h3>


- 代码

```cj
public let hdc: RgfHdc
```
