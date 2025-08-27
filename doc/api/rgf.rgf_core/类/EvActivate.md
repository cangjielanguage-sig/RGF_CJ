# 类

<h2 id="class-evactivate">class EvActivate</h2>

```cj
public open class EvActivate <: EvCore
```
窗口激活 - 事件参数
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

<h3 id="let-hwnd">let hwnd</h3>

```cj
public let hwnd:?RgfHwnd
```
要激活或停用的窗口的句柄
<h3 id="let-minimized">let minimized</h3>

```cj
public let minimized: Bool
```
窗口是否已最小化
<h3 id="let-state">let state</h3>

```cj
public let state: EmActivate
```

