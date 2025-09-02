# 类
## class EvPrint
```cj
public open class EvPrint <: EvCore
```
打印 - 事件参数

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

### let flags
```cj
public let flags: UInt32
```


### let hdc
```cj
public let hdc: RgfHdc
```


