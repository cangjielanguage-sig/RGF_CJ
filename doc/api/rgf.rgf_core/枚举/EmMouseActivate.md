# 枚举
## enum EmMouseActivate
```cj
public enum EmMouseActivate
```
鼠标激活类型

### func \!\=\(EmMouseActivate\)
```cj
public operator func !=(right: EmMouseActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmMouseActivate||

### func \=\=\(EmMouseActivate\)
```cj
public operator func ==(right: EmMouseActivate): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmMouseActivate||

### func e2Num\(EmMouseActivate\)
```cj
public const static func e2Num(tk: EmMouseActivate): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmMouseActivate||

### func num2e\(UInt8\)
```cj
public const static func num2e(num: UInt8): EmMouseActivate
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

### ActivateAndEat
```cj
ActivateAndEat
```
激活窗口，并丢弃鼠标消息。

### Activate
```cj
Activate
```
激活窗口，并且不丢弃鼠标消息。

### NoActivateAndEat
```cj
NoActivateAndEat
```
不激活窗口，但丢弃鼠标消息。

### NoActivate
```cj
NoActivate
```
不激活窗口，并且不丢弃鼠标消息。

