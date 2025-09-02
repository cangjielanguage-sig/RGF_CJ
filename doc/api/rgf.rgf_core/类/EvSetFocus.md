# 类
## class EvSetFocus
```cj
public open class EvSetFocus <: EvCore
```
获得焦点 - 事件参数

### func init\(UInt64\,Int64\)
```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let hwnd
```cj
public let hwnd:?RgfHwnd
```
已失去键盘焦点的窗口的句柄

