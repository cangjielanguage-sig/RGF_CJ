# 类
## class EvMouseActivate
```cj
public open class EvMouseActivate <: EvCore
```
鼠标激活窗口 - 事件参数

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
光标位置的命中测试结果

### let msMessage
```cj
public let msMessage: Int32
```
触发此事件的鼠标窗口消息

### let parentHwnd
```cj
public let parentHwnd: RgfHwnd
```
包含光标的窗口的句柄

