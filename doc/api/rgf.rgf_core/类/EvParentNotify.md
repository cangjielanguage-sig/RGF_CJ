# 类
## class EvParentNotify
```cj
public open class EvParentNotify <: EvCore
```
父级通知 - 事件参数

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

### let high16Bit
```cj
public let high16Bit: UInt32
```


### let hwnd
```cj
public let hwnd:?RgfHwnd
```


### let msg
```cj
public let msg: UInt32
```


### let point
```cj
public let point:?Point
```


