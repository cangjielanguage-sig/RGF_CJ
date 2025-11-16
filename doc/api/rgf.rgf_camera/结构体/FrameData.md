# 结构体
## struct FrameData
```cj
public struct FrameData
```
摄像头采集到的单帧数据

### var currentLength
```cj
public var currentLength: DWORD = 0
```
帧数据长度

### var data
```cj
public var data = CPointer < BYTE >()
```
帧数据指针

### var maxLen
```cj
public var maxLen: DWORD = 0
```
帧数据最大长度

