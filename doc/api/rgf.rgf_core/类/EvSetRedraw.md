# 类
## class EvSetRedraw
```cj
public open class EvSetRedraw <: EvCore
```
设置是否可以重绘 - 事件参数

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

### let redraw
```cj
public let redraw: Bool
```
对象是否可以重画

