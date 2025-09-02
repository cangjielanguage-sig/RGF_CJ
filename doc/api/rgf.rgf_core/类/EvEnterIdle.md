# 类
## class EvEnterIdle
```cj
public open class EvEnterIdle <: EvCore
```
进入空闲状态 - 事件参数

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

### let fType
```cj
public let fType: EmMsgFilter
```
DialogBox 或 MessageBox

### let hwnd
```cj
public let hwnd: RgfHwnd
```
进入空闲态的句柄

