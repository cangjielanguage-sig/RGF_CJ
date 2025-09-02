# 类
## class EvScrollClipboard
```cj
public open class EvScrollClipboard <: EvCore
```
剪贴板滚动 - 事件参数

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

### let hwnd
```cj
public let hwnd: RgfHwnd
```
发送源控件句柄，可能为空

### let pos
```cj
public let pos:?UInt32
```
滚动条值

### let sbCode
```cj
public let sbCode: EmScrollCode
```
滚动条代码

