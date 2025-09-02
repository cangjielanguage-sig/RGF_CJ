# 类
## class EvCopyData
```cj
public open class EvCopyData <: EvCore
```
复制数据 - 事件参数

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


### var cbData
```cj
public var cbData: UInt32
```


### var dwData
```cj
public var dwData: UInt64
```


### var lpData
```cj
public var lpData: CPointer < Unit >
```


### let srcHwnd
```cj
public let srcHwnd: RgfHwnd
```


