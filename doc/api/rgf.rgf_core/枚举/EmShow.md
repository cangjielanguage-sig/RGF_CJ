# 枚举
## enum EmShow
```cj
public enum EmShow
```
窗口可视状态

### func \!\=\(EmShow\)
```cj
public operator func !=(right: EmShow): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmShow||

### func \=\=\(EmShow\)
```cj
public operator func ==(right: EmShow): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmShow||

### func e2Num\(EmShow\)
```cj
public const static func e2Num(tk: EmShow): UInt8
```
未定义

参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmShow||

### func num2e\(UInt8\)
```cj
public const static func num2e(num: UInt8): EmShow
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

### Null
```cj
Null
```
正在还原窗口的所有者(父级)窗口。

### OtherUnzoom
```cj
OtherUnzoom
```


### OtherZoom
```cj
OtherZoom
```
正在展示窗口，因为最大化窗口已还原或最小化。

### ParentClosing
```cj
ParentClosing
```
窗口正被已最大化的另一个窗口覆盖。

### ParentOpening
```cj
ParentOpening
```
窗口的所有者(父级)窗口正在最小化。

