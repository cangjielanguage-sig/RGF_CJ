# 类
## class CameraManager
```cj
public class CameraManager
```
摄像头管理类

### func frameLock\(\)
```cj
public func frameLock():?FrameData
```
帧锁定，获取帧数据

返回: 

- 返回是否成功

### func frameUnLock\(\)
```cj
public func frameUnLock(): Bool
```
帧解锁

返回: 

- 返回是否成功

### func getDeviceFormats\(UInt32\)
```cj
public func getDeviceFormats(idx: UInt32): Array < CameraFormat >
```
获取指定设备所有格式

参数: 

|名称|类型|描述|
|---|---|---|
|idx|UInt32||

返回: 

- 返回格式数组

### func getDeviceName\(PackageClass,UInt32\)
```cj
public func getDeviceName(mfClass: PackageClass, idx: UInt32): String
```
获取指定设备名称

参数: 

|名称|类型|描述|
|---|---|---|
|mfClass|PackageClass||
|idx|UInt32||

返回: 

- 返回字符串（需要释放）

### func init\(\)
```cj
public init()
```


### func initialize\(\)
```cj
public func initialize(): Bool
```
初始化摄像头管理器

返回: 

- 返回是否成功

### func loadDevices\(\)
```cj
public func loadDevices(): Bool
```
载入设备集合

返回: 

- 返回是否成功且数量非0

### func select\(UInt32,CameraSize,GUID\)
```cj
public func select(idx: UInt32, size: CameraSize, subtype!: GUID = GUID(22, 0x0000, 0x0010u16, 0x80, 0x00, 0x00, 0xaa, 0x00, 0x38, 0x9b, 0x71)): Bool
```
选中设备及格式

参数: 

|名称|类型|描述|
|---|---|---|
|idx|UInt32||
|size|CameraSize||
|subtype|GUID||

返回: 

- 返回是否成功

### func shutdown\(\)
```cj
public func shutdown(): Bool
```
关闭摄像头管理器

返回: 

- 返回是否成功

### func unloadDevices\(\)
```cj
public func unloadDevices(): Bool
```
卸载设备集合

返回: 

- 返回是否成功

### func unselect\(\)
```cj
public func unselect(): Bool
```
取消选中设备及格式

返回: 

- 返回是否成功

### prop deviceCount: UInt32
```cj
public prop deviceCount: UInt32
```
获取设备数量

