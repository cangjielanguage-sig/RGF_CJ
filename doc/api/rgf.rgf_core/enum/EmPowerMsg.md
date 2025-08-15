# 枚举

<h2 id="enum-empowermsg">enum EmPowerMsg</h2>

电量消息类型
- 代码

```cj
public enum EmPowerMsg
```
<h3 id="func-=empowermsg">func !=(EmPowerMsg)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmPowerMsg||
- 代码

```cj
public operator func !=(right: EmPowerMsg): Bool
```
<h3 id="func-==empowermsg">func ==(EmPowerMsg)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmPowerMsg||
- 代码

```cj
public operator func ==(right: EmPowerMsg): Bool
```
<h3 id="func-e2numempowermsg">func e2Num(EmPowerMsg)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmPowerMsg||
- 代码

```cj
public const static func e2Num(tk: EmPowerMsg): UInt16
```
<h3 id="func-num2euint16">func num2e(UInt16)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt16||
- 代码

```cj
public const static func num2e(num: UInt16): EmPowerMsg
```
<h3 id="apmbatterylow">ApmBatteryLow</h3>


- 代码

```cj
ApmBatteryLow
```
<h3 id="apmoemevent">ApmOemEvent</h3>


- 代码

```cj
ApmOemEvent
```
<h3 id="apmpowerstatuschange">ApmPowerStatusChange</h3>


- 代码

```cj
ApmPowerStatusChange
```
<h3 id="apmquerystandby">ApmQueryStandby</h3>


- 代码

```cj
ApmQueryStandby
```
<h3 id="apmquerystandbyfailed">ApmQueryStandbyFailed</h3>


- 代码

```cj
ApmQueryStandbyFailed
```
<h3 id="apmquerysuspend">ApmQuerySuspend</h3>


- 代码

```cj
ApmQuerySuspend
```
<h3 id="apmquerysuspendfailed">ApmQuerySuspendFailed</h3>


- 代码

```cj
ApmQuerySuspendFailed
```
<h3 id="apmresumeautomatic">ApmResumeAutomatic</h3>


- 代码

```cj
ApmResumeAutomatic
```
<h3 id="apmresumecritical">ApmResumeCritical</h3>


- 代码

```cj
ApmResumeCritical
```
<h3 id="apmresumestandby">ApmResumeStandby</h3>


- 代码

```cj
ApmResumeStandby
```
<h3 id="apmresumesuspend">ApmResumeSuspend</h3>


- 代码

```cj
ApmResumeSuspend
```
<h3 id="apmstandby">ApmStandby</h3>


- 代码

```cj
ApmStandby
```
<h3 id="apmsuspend">ApmSuspend</h3>


- 代码

```cj
ApmSuspend
```
<h3 id="powersettingchange">PowerSettingChange</h3>


- 代码

```cj
PowerSettingChange
```
