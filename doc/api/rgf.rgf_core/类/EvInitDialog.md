# 类
## class EvInitDialog
```cj
public open class EvInitDialog <: EvCore
```
初始化对话框 - 事件参数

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

### let hwnd
```cj
public let hwnd: RgfHwnd
```
控件的句柄，用于接收默认键盘焦点。 仅当对话框过程返回 TRUE 时，系统才会分配默认键盘焦点

