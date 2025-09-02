# 类
## class EvDisplayChange
```cj
public open class EvDisplayChange <: EvCore
```
显示器变更 - 事件参数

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

### let pxBit
```cj
public let pxBit: UInt32
```
显示的新图像深度，以每像素位数为单位

### let resolution
```cj
public let resolution: Size
```
屏幕分辨率

