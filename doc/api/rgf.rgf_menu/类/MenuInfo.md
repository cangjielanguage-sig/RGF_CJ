# 类
## class MenuInfo
```cj
public class MenuInfo <: ToString
```
菜单信息类

### func init\(HBRUSH\,UInt32\,UInt32\,UInt32\,UInt32\,UInt64\)
```cj
public init(hbrBack: HBRUSH, fMask: UInt32, dwStyle: UInt32, cyMax: UInt32, dwContextHelpID: UInt32, dwMenuData: UInt64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|hbrBack|HBRUSH||
|fMask|UInt32||
|dwStyle|UInt32||
|cyMax|UInt32||
|dwContextHelpID|UInt32||
|dwMenuData|UInt64||

### func toString\(\)
```cj
public override func toString(): String
```


### let cyMax
```cj
public let cyMax: UInt32
```


### let dwContextHelpID
```cj
public let dwContextHelpID: UInt32
```


### let dwMenuData
```cj
public let dwMenuData: UInt64
```


### let dwStyle
```cj
public let dwStyle: UInt32
```


### let fMask
```cj
public let fMask: UInt32
```


### let hbrBack
```cj
public let hbrBack: HBRUSH
```


