# 类
## class AudioManager
```cj
public class AudioManager
```
音频管理类

### func initialize\(\)
```cj
public static func initialize(): Bool
```
初始化音频播放能力

返回: 

- 是否成功

### func loadAudio\(String,String\)
```cj
public static func loadAudio(filename: String, clipName: String): Bool
```
加载音频

参数: 

|名称|类型|描述|
|---|---|---|
|filename|String|wav文件路径|
|clipName|String|名称|

返回: 

- 是否成功

### func pause\(String\)
```cj
public static func pause(clipName: String): Unit
```
暂停音频

参数: 

|名称|类型|描述|
|---|---|---|
|clipName|String|名称|

### func play\(String,Float32,Bool\)
```cj
public static func play(clipName: String, volume: Float32, loop: Bool): Bool
```
播放音频

参数: 

|名称|类型|描述|
|---|---|---|
|clipName|String|名称|
|volume|Float32|音量 0~1.0|
|loop|Bool|循环播放|

返回: 

- 是否成功

### func resume\(String\)
```cj
public static func resume(clipName: String): Unit
```
继续音频

参数: 

|名称|类型|描述|
|---|---|---|
|clipName|String|名称|

### func setMasterVolume\(Float32\)
```cj
public static func setMasterVolume(volume: Float32): Unit
```
设置主设备音量

参数: 

|名称|类型|描述|
|---|---|---|
|volume|Float32|音量 0~1.0|

### func setVolume\(String,Float32\)
```cj
public static func setVolume(clipName: String, volume: Float32): Unit
```
设置音频音量

参数: 

|名称|类型|描述|
|---|---|---|
|clipName|String|名称|
|volume|Float32|音量 0~1.0|

### func shutdown\(\)
```cj
public static func shutdown(): Unit
```
关闭音频播放能力

### func stopAll\(\)
```cj
public static func stopAll(): Unit
```
停止所有音频

### func stop\(String\)
```cj
public static func stop(clipName: String): Unit
```
停止音频

参数: 

|名称|类型|描述|
|---|---|---|
|clipName|String|名称|

### func unloadAll\(\)
```cj
public static func unloadAll(): Unit
```
卸载所有音频文件

### func unloadAudio\(String\)
```cj
public static func unloadAudio(clipName: String): Unit
```
卸载音频

参数: 

|名称|类型|描述|
|---|---|---|
|clipName|String|名称|

### func update\(\)
```cj
public static func update(): Unit
```
更新状态

