# 类
## class EvDevModeChange
```cj
public open class EvDevModeChange <: EvCore
```
用户更改设备模式设置 - 事件参数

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

### let deviceName
```cj
public let deviceName: String
```
指定设备名称的字符串

