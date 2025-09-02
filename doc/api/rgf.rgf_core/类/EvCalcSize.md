# 类
## class EvCalcSize
```cj
public open class EvCalcSize <: EvCore
```
计算窗口矩形 - 事件参数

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


### let calcValidRects
```cj
public let calcValidRects: Bool
```
指定应用程序是否应指定工作区的哪个部分包含有效信息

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


### var rect1
```cj
public var rect1: Rect
```
窗口当前位置矩形，（返回: 窗口返回的工作区矩形）

### var rect2
```cj
public var rect2: Rect
```
移动窗口之前窗口的坐标，（返回: 有效的目标矩形）

### var rect3
```cj
public var rect3: Rect
```
移动窗口之前窗口工作区的坐标，（返回: 有效的源矩形）

### var x
```cj
public var x: Int32
```


### var y
```cj
public var y: Int32
```


