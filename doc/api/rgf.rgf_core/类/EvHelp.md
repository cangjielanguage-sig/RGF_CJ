# 类
## class EvHelp
```cj
public open class EvHelp <: EvCore
```
用户请求帮助 - 事件参数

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


### var contextId
```cj
public var contextId: UInt64
```


### var contextType
```cj
public var contextType: Int32
```


### var ctrlId
```cj
public var ctrlId: Int32
```


### var itemHandle
```cj
public var itemHandle: CPointer < Unit >
```


### var mousePos
```cj
public var mousePos: Point
```


### var size
```cj
public var size: UInt32
```


