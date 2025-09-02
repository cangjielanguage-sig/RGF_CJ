# 类
## class EvMenuGetObject
```cj
public open class EvMenuGetObject <: EvCore
```
菜单获取对象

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


### var dwFlags
```cj
public var dwFlags: UInt32
```


### var hmenu
```cj
public var hmenu: CPointer < Unit >
```


### var pvObj
```cj
public var pvObj: CPointer < Unit >
```


### var riid
```cj
public var riid: CPointer < Unit >
```


### var uPos
```cj
public var uPos: UInt32
```


