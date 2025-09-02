# 类
## class EvWindowPosChange
```cj
public open class EvWindowPosChange <: EvCore
```
窗口位置变更 - 事件参数

### func init\(UInt32\,UInt64\,Int64\)
```cj
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

### func postProcess\(\)
```cj
public func postProcess()
```


### var cx
```cj
public var cx: Int32
```


### var cy
```cj
public var cy: Int32
```


### var flags
```cj
public var flags: UInt32
```


### let hwndInsertAfter
```cj
public let hwndInsertAfter: RgfHwnd
```


### let hwnd
```cj
public let hwnd: RgfHwnd
```


### var x
```cj
public var x: Int32
```


### var y
```cj
public var y: Int32
```


