# 类
## class EvNcPaint
```cj
public open class EvNcPaint <: EvCore
```
非客户区绘制 - 事件参数

### func init\(RgfHwnd\,UInt64\,Int64\)
```cj
public init(hwnd: RgfHwnd, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd||
|wParam|UInt64||
|lParam|Int64||

### func postProcess\(RgfHwnd\)
```cj
public func postProcess(hwnd: RgfHwnd)
```


参数: 

|名称|类型|描述|
|---|---|---|
|hwnd|RgfHwnd||

### let hdc
```cj
public let hdc: RgfHdc
```


