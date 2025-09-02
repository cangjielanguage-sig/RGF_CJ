# 类
## class EvDwmColorizationColorChanged
```cj
public open class EvDwmColorizationColorChanged <: EvCore
```
DWM着色器色彩变更 - 事件参数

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

### let colorizationColor
```cj
public let colorizationColor: UInt32
```
0xAARRGGBB

### let opacity
```cj
public let opacity: Bool
```


