# 类
## class EvGetMinMaxInfo
```cj
public open class EvGetMinMaxInfo <: EvCore
```
窗口的大小或位置即将更改 - 事件参数

### func init\(UInt64\,Int64\)
```cj
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### func postProcess\(\)
```cj
public func postProcess()
```


### var ptMaxPosition
```cj
public var ptMaxPosition: Point
```


### var ptMaxSize
```cj
public var ptMaxSize: Point
```


### var ptMaxTrackSize
```cj
public var ptMaxTrackSize: Point
```


### var ptMinTrackSize
```cj
public var ptMinTrackSize: Point
```


### var ptReserved
```cj
public var ptReserved: Point
```


