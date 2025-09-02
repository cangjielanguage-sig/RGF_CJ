# 类
## class EvWtsSessionChange
```cj
public open class EvWtsSessionChange <: EvCore
```
通知应用程序会话状态的更改 - 事件参数

### func init\(UInt64\,Int64\)
```cj
@OverflowWrapping
public init(wParam: UInt64, lParam: Int64)
```


参数: 

|名称|类型|描述|
|---|---|---|
|wParam|UInt64||
|lParam|Int64||

### let sessionId
```cj
public let sessionId: UInt32
```


### let state
```cj
public let state: EmWinTerminalServerState
```
光标位置的命中测试结果

