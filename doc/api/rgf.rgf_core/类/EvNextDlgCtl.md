# 类
## class EvNextDlgCtl
```cj
public open class EvNextDlgCtl <: EvCore
```
对话框焦点变更 - 事件参数

### func init\(UInt64\,Int64\)
```cj
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let hwnd
```cj
public let hwnd:?RgfHwnd
```
接收焦点的控件关联的句柄

### let next
```cj
public let next:?Bool
```
允许Tab切换的下一个或上一个控件是否接收焦点

