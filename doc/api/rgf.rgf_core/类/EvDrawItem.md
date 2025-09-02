# 类
## class EvDrawItem
```cj
public open class EvDrawItem <: EvCore
```
单项绘制 - 事件参数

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


### var ctlID
```cj
public var ctlID: UInt32
```


### var ctlType
```cj
public var ctlType: UInt32
```


### let hDC
```cj
public let hDC: RgfHdc
```


### let hwndItem
```cj
public let hwndItem: RgfHwnd
```


### let id
```cj
public let id: UInt64
```


### var itemAction
```cj
public var itemAction: UInt32
```


### var itemData
```cj
public var itemData: UInt64
```


### var itemID
```cj
public var itemID: UInt32
```


### var itemState
```cj
public var itemState: UInt32
```


### var rcItem
```cj
public var rcItem: Rect = Rect()
```


