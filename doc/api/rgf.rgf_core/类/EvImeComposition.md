# 类
## class EvImeComposition
```cj
public open class EvImeComposition <: EvCore
```
输入法IME组合窗 - 事件参数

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

### let dbcsChar
```cj
public let dbcsChar: UInt32
```
DBCS 字符

### let flags
```cj
public let flags: UInt32
```
GCS_RESULTCLAUSE                0x1000

