# 类
## class EvInput
```cj
public open class EvInput <: EvCore
```
输入 - 事件参数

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

### let flag
```cj
public let flag: EmInput
```


### let handle
```cj
public let handle: CPointer < Unit >
```


