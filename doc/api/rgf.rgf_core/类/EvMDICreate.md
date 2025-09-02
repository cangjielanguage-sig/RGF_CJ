# 类
## class EvMDICreate
```cj
public open class EvMDICreate <: EvCore
```
多文档窗口创建 - 事件参数

### func init\(UInt64\,Int64\)
```cj
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### var cx
```cj
public var cx: Int32
```


### var cy
```cj
public var cy: Int32
```


### var owner
```cj
public var owner: CPointer < Unit >
```


### var paramL
```cj
public var paramL: Int64
```


### var style
```cj
public var style: UInt32
```


### var szClass
```cj
public var szClass: String
```


### var szTitle
```cj
public var szTitle: String
```


### var x
```cj
public var x: Int32
```


### var y
```cj
public var y: Int32
```


