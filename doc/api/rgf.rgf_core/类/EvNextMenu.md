# 类
## class EvNextMenu
```cj
public open class EvNextMenu <: EvCore
```
下一个菜单项 - 事件参数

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

### func postProcess\(\)
```cj
public func postProcess()
```


### var hmenuIn
```cj
public var hmenuIn: CPointer < Unit >
```


### var hmenuNext
```cj
public var hmenuNext: CPointer < Unit >
```


### var hwndNext
```cj
public var hwndNext: RgfHwnd
```


### let key
```cj
public let key: EmKey
```


