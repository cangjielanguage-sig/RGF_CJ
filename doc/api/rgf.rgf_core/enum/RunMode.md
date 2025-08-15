# 枚举

<h2 id="enum-runmode">enum RunMode</h2>

主函数执行模式
- 代码

```cj
public enum RunMode
```
<h3 id="cjmainthread">CJMainThread</h3>

直接基于仓颉主线程
- 代码

```cj
CJMainThread
```
<h3 id="systhreadandasyn">SysThreadAndAsyn</h3>

新建系统线程，并且异步不阻塞
- 代码

```cj
SysThreadAndAsyn
```
<h3 id="systhreadandwait">SysThreadAndWait</h3>

新建系统线程，并等待执行结束
- 代码

```cj
SysThreadAndWait
```
