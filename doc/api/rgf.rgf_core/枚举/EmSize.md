# 枚举
## enum EmSize
```cj
public enum EmSize
```
尺寸变更类型

### func \!\=\(EmSize\)
```cj
public operator func !=(right: EmSize): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmSize||

### func \=\=\(EmSize\)
```cj
public operator func ==(right: EmSize): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmSize||

### func e2Num\(EmSize\)
```cj
public const static func e2Num(tk: EmSize): UInt8
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmSize||

### func num2e\(UInt8\)
```cj
public const static func num2e(num: UInt8): EmSize
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt8||

### MaxHide
```cj
MaxHide
```
当其他一些窗口最大化时，消息将发送到所有弹出窗口。

### MaxShow
```cj
MaxShow
```
当其他一些窗口还原到其之前的大小时，消息将发送到所有弹出窗口。

### Maximized
```cj
Maximized
```
窗口已最大化。

### Minimized
```cj
Minimized
```
窗口已最小化。

### Restored
```cj
Restored
```
窗口已调整大小，但 Minimized 和 Maximized 值都不适用。

