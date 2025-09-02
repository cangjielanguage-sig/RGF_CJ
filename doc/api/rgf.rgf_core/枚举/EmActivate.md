# 枚举
## enum EmActivate
```cj
public enum EmActivate
```
窗口激活类型

### func \!\=\(EmActivate\)
```cj
public operator func !=(right: EmActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmActivate||

### func \=\=\(EmActivate\)
```cj
public operator func ==(right: EmActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmActivate||

### func e2Num\(EmActivate\)
```cj
public const static func e2Num(tk: EmActivate): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmActivate||

### func num2e\(UInt8\)
```cj
public const static func num2e(num: UInt8): EmActivate
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

### Active
```cj
Active
```
正在通过除鼠标单击以外的某种方法激活窗口（例如，通过使用键盘接口选择窗口）。

### ClickActive
```cj
ClickActive
```
正在通过鼠标单击激活窗口。

### InActive
```cj
InActive
```
正在停用窗口。

