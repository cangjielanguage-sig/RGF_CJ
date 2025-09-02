# 类
## class EvCaptureChanged
```cj
public open class EvCaptureChanged <: EvCore
```
鼠标捕获状态变更 - 事件参数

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
public let hwnd: RgfHwnd
```
获取鼠标捕获的窗口的句柄

