# 类
## class EvPointerActivate
```cj
public open class EvPointerActivate <: EvCore
```
窗口点位激活 - 事件参数

### func init\(UInt64\,Int64\)
```cj
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let hitTest
```cj
public let hitTest: EmHitTest
```
位置的命中测试结果

### let hwnd
```cj
public let hwnd: RgfHwnd
```
激活窗口句柄

### let pointerId
```cj
public let pointerId: UInt32
```
指针标识符

