# 类
## class EvChangeCbChain
```cj
public open class EvChangeCbChain <: EvCore
```
变更剪贴板链 - 事件参数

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


### let nextHwnd
```cj
public let nextHwnd:?RgfHwnd
```


