# 枚举

<h2 id="enum-EmPowerMsg">enum EmPowerMsg</h2>

电量消息类型
- 代码

```cj
public enum EmPowerMsg
```
<h3 id="func-=EmPowerMsg">func !=(EmPowerMsg)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmPowerMsg||
- 代码

```cj
public operator func !=(right: EmPowerMsg): Bool
```
<h3 id="func-==EmPowerMsg">func ==(EmPowerMsg)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|right|EmPowerMsg||
- 代码

```cj
public operator func ==(right: EmPowerMsg): Bool
```
<h3 id="func-e2NumEmPowerMsg">func e2Num(EmPowerMsg)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|tk|EmPowerMsg||
- 代码

```cj
public const static func e2Num(tk: EmPowerMsg): UInt16
```
<h3 id="func-num2eUInt16">func num2e(UInt16)</h3>


- 参数

|名称|类型|描述|
|---|---|---|
|num|UInt16||
- 代码

```cj
public const static func num2e(num: UInt16): EmPowerMsg
```
<h3 id="ApmBatteryLow">ApmBatteryLow</h3>


- 代码

```cj
ApmBatteryLow
```
<h3 id="ApmOemEvent">ApmOemEvent</h3>


- 代码

```cj
ApmOemEvent
```
<h3 id="ApmPowerStatusChange">ApmPowerStatusChange</h3>


- 代码

```cj
ApmPowerStatusChange
```
<h3 id="ApmQueryStandby">ApmQueryStandby</h3>


- 代码

```cj
ApmQueryStandby
```
<h3 id="ApmQueryStandbyFailed">ApmQueryStandbyFailed</h3>


- 代码

```cj
ApmQueryStandbyFailed
```
<h3 id="ApmQuerySuspend">ApmQuerySuspend</h3>


- 代码

```cj
ApmQuerySuspend
```
<h3 id="ApmQuerySuspendFailed">ApmQuerySuspendFailed</h3>


- 代码

```cj
ApmQuerySuspendFailed
```
<h3 id="ApmResumeAutomatic">ApmResumeAutomatic</h3>


- 代码

```cj
ApmResumeAutomatic
```
<h3 id="ApmResumeCritical">ApmResumeCritical</h3>


- 代码

```cj
ApmResumeCritical
```
<h3 id="ApmResumeStandby">ApmResumeStandby</h3>


- 代码

```cj
ApmResumeStandby
```
<h3 id="ApmResumeSuspend">ApmResumeSuspend</h3>


- 代码

```cj
ApmResumeSuspend
```
<h3 id="ApmStandby">ApmStandby</h3>


- 代码

```cj
ApmStandby
```
<h3 id="ApmSuspend">ApmSuspend</h3>


- 代码

```cj
ApmSuspend
```
<h3 id="PowerSettingChange">PowerSettingChange</h3>


- 代码

```cj
PowerSettingChange
```
