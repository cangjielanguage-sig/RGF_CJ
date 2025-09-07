# 类
## class EvCreate
```cj
public open class EvCreate <: EvCore
```
创建窗口 - 事件参数

### func init\(UInt32,UInt64,Int64\)
```cj
public init(uMsg: UInt32, wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|uMsg|UInt32||
|wParam|UInt64||
|lParam|Int64||

### let cx
```cj
public let cx: Int32
```


### let cy
```cj
public let cy: Int32
```


### let dwExStyle
```cj
public let dwExStyle: UInt32
```


### let hwndParent
```cj
public let hwndParent: RgfHwnd
```
public var lpCreateParams:LPVOID;
    public var hInstance:HINSTANCE;
    public var hMenu:HMENU;

### let lpszClass
```cj
public let lpszClass: String
```


### let lpszName
```cj
public let lpszName: String
```


### let style
```cj
public let style: Int32
```


### let x
```cj
public let x: Int32
```


### let y
```cj
public let y: Int32
```


