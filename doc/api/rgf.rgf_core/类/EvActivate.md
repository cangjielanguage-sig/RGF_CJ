# 类
## class EvActivate
```cj
public open class EvActivate <: EvCore
```
窗口激活 - 事件参数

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
要激活或停用的窗口的句柄

### let minimized
```cj
public let minimized: Bool
```
窗口是否已最小化

### let state
```cj
public let state: EmActivate
```


