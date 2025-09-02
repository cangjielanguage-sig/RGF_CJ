# 类
## class MenuItemInfo
```cj
public class MenuItemInfo <: ToString
```
菜单项信息类

### func init\(UINT\,UINT\,UINT\,UINT\,HMENU\,HBITMAP\,HBITMAP\,ULONG\_PTR\,String\,UINT\,HBITMAP\)
```cj
public init(fMask: UINT, fType: UINT, fState: UINT, wID: UINT, hSubMenu: HMENU, hbmpChecked: HBITMAP, hbmpUnchecked: HBITMAP, dwItemData: ULONG_PTR, dwTypeData: String, cch: UINT, hbmpItem: HBITMAP)
```


参数: 

|名称|类型|描述|
|---|---|---|
|fMask|UINT||
|fType|UINT||
|fState|UINT||
|wID|UINT||
|hSubMenu|HMENU||
|hbmpChecked|HBITMAP||
|hbmpUnchecked|HBITMAP||
|dwItemData|ULONG_PTR||
|dwTypeData|String||
|cch|UINT||
|hbmpItem|HBITMAP||

### func toString\(\)
```cj
public override func toString(): String
```


### let cch
```cj
public let cch: UINT
```


### let dwItemData
```cj
public let dwItemData: ULONG_PTR
```


### let dwTypeData
```cj
public let dwTypeData: String
```


### let fMask
```cj
public let fMask: UINT
```


### let fState
```cj
public let fState: UINT
```


### let fType
```cj
public let fType: UINT
```


### let hSubMenu
```cj
public let hSubMenu: HMENU
```


### let hbmpChecked
```cj
public let hbmpChecked: HBITMAP
```


### let hbmpItem
```cj
public let hbmpItem: HBITMAP
```


### let hbmpUnchecked
```cj
public let hbmpUnchecked: HBITMAP
```


### let wID
```cj
public let wID: UINT
```


