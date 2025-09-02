# 类
## class EvContextMenu
```cj
public open class EvContextMenu <: EvCore
```
上下文菜单 - 事件参数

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


### let pos
```cj
public let pos: Point
```


