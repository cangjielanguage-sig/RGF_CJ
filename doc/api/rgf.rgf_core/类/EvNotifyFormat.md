# 类
## class EvNotifyFormat
```cj
public open class EvNotifyFormat <: EvCore
```
确定窗口接受 ANSI 或 Unicode 结构 - 事件参数

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>建议都采用 Unicode</p>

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

### let command
```cj
public let command: EmNfCommand
```


### let hwnd
```cj
public let hwnd: RgfHwnd
```


