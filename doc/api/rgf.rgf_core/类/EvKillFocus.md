# 类
## class EvKillFocus
```cj
public open class EvKillFocus <: EvCore
```
失去焦点 - 事件参数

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
接收键盘焦点的窗口的句柄

