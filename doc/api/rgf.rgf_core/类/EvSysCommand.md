# 类
## class EvSysCommand
```cj
public open class EvSysCommand <: EvCore
```
系统命令 - 事件参数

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

### let cmd
```cj
public let cmd: EmSysCommand
```
命令类型

### let point
```cj
public let point:?Point
```
光标位置

