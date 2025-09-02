# 类
## class EvGetText
```cj
public open class EvGetText <: EvCore
```
获取文本 - 事件参数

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

### func postProcess\(Int64\)
```cj
public func postProcess(input: Int64): Int64
```


参数: 

|名称|类型|描述|
|---|---|---|
|input|Int64||

### let len
```cj
public let len: Int64
```
请求的长度

### var str
```cj
public var str: String
```
置入的文本

