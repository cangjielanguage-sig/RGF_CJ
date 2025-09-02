# 类
## class EvNcMouseHit
```cj
public open class EvNcMouseHit <: EvCore
```
非客户区鼠标命中测试 - 事件参数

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

### let point
```cj
public let point: Point
```


