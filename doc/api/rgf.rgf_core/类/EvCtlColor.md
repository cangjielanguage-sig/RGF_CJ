# 类
## class EvCtlColor
```cj
public open class EvCtlColor <: EvCore
```
更改组件色彩 - 事件参数

### func init\(UInt32\,UInt64\,Int64\)
```cj
@OverflowWrapping
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

### let devContext
```cj
public let devContext: RgfHdc
```
设备上下文

### let hwnd
```cj
public let hwnd: RgfHwnd
```
相关控件句柄

