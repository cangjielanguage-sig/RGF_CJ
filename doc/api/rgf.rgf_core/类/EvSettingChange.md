# 类
## class EvSettingChange
```cj
public open class EvSettingChange <: EvCore
```
系统参数设置变更 - 事件参数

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

### let flags
```cj
public let flags: EmSpiFlags
```
要检索或设置的系统范围参数

### let section
```cj
public let section: String
```


