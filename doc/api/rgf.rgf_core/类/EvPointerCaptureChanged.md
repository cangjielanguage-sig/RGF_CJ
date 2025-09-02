# 类
## class EvPointerCaptureChanged
```cj
public open class EvPointerCaptureChanged <: EvCore
```
窗口点位捕获状态变更 - 事件参数

### func init\(UInt64\,Int64\)
```cj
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
捕获输入的窗口句柄

### let pointerId
```cj
public let pointerId: UInt32
```
指针标识符

