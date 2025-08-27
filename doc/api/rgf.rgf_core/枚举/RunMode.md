# 枚举

<h2 id="enum-runmode">enum RunMode</h2>

```cj
public enum RunMode
```
主函数执行模式
<h3 id="cjmainthread">CJMainThread</h3>

```cj
CJMainThread
```
直接基于仓颉主线程
<h3 id="systhreadandasyn">SysThreadAndAsyn</h3>

```cj
SysThreadAndAsyn
```
新建系统线程，并且异步不阻塞
<h3 id="systhreadandwait">SysThreadAndWait</h3>

```cj
SysThreadAndWait
```
新建系统线程，并等待执行结束
