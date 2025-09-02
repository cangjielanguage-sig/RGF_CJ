# 枚举
## enum RunMode
```cj
public enum RunMode
```
主函数执行模式

### CJMainThread
```cj
CJMainThread
```
直接基于仓颉主线程

### SysThreadAndAsyn
```cj
SysThreadAndAsyn
```
新建系统线程，并且异步不阻塞

### SysThreadAndWait
```cj
SysThreadAndWait
```
新建系统线程，并等待执行结束

