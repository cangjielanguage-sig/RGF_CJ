# 枚举
## enum EmPowerMsg
```cj
public enum EmPowerMsg
```
电量消息类型

### func \!\=\(EmPowerMsg\)
```cj
public operator func !=(right: EmPowerMsg): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmPowerMsg||

### func \=\=\(EmPowerMsg\)
```cj
public operator func ==(right: EmPowerMsg): Bool
```


参数: 

|名称|类型|描述|
|---|---|---|
|right|EmPowerMsg||

### func e2Num\(EmPowerMsg\)
```cj
public const static func e2Num(tk: EmPowerMsg): UInt16
```


参数: 

|名称|类型|描述|
|---|---|---|
|tk|EmPowerMsg||

### func num2e\(UInt16\)
```cj
public const static func num2e(num: UInt16): EmPowerMsg
```


参数: 

|名称|类型|描述|
|---|---|---|
|num|UInt16||

### ApmBatteryLow
```cj
ApmBatteryLow
```


### ApmOemEvent
```cj
ApmOemEvent
```


### ApmPowerStatusChange
```cj
ApmPowerStatusChange
```


### ApmQueryStandbyFailed
```cj
ApmQueryStandbyFailed
```


### ApmQueryStandby
```cj
ApmQueryStandby
```


### ApmQuerySuspendFailed
```cj
ApmQuerySuspendFailed
```


### ApmQuerySuspend
```cj
ApmQuerySuspend
```


### ApmResumeAutomatic
```cj
ApmResumeAutomatic
```


### ApmResumeCritical
```cj
ApmResumeCritical
```


### ApmResumeStandby
```cj
ApmResumeStandby
```


### ApmResumeSuspend
```cj
ApmResumeSuspend
```


### ApmStandby
```cj
ApmStandby
```


### ApmSuspend
```cj
ApmSuspend
```


### PowerSettingChange
```cj
PowerSettingChange
```


