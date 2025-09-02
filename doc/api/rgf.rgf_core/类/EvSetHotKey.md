# 类
## class EvSetHotKey
```cj
public open class EvSetHotKey <: EvCore
```
设置热键 - 事件参数

### func init\(UInt64\,Int64\)
```cj
public init(wParam: UInt64, lParam: Int64)
```
Shift 键 是否按下

参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let alt
```cj
public let alt: Bool
```


### let control
```cj
public let control: Bool
```
Alt 键 是否按下

### let ext
```cj
public let ext: Bool
```
Ctrl 键 是否按下

### let key
```cj
public let key: EmKey
```


### let shift
```cj
public let shift: Bool
```
扩展 键 是否按下

