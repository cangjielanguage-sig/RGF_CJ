# 类
## class EvAppCommand
```cj
public open class EvAppCommand <: EvCore
```
应用程序命令 - 事件参数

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
public let flags: UInt32
```


### let hwnd
```cj
public let hwnd: RgfHwnd
```


