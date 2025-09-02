# 类
## class EvStyleChange
```cj
public open class EvStyleChange <: EvCore
```
窗口风格变更 - 事件参数

### func init\(UInt32\,UInt64\,Int64\)
```cj
@OverflowWrapping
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


### let changeExStyle
```cj
public let changeExStyle: Bool
```
窗口扩展风格被更改

### let changeStyle
```cj
public let changeStyle: Bool
```
窗口风格被更改

### var styleNew
```cj
public var styleNew: UInt32
```
新风格

### var styleOld
```cj
public var styleOld: UInt32
```
旧风格

