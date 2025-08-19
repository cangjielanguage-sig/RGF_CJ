# 类

<h2 id="class-rtimer">class RTimer</h2>

```cj
public class RTimer <: Hashable & Equatable < RTimer >
```
RGF定时器
<h3 id="func-=rtimer">func !=(RTimer)</h3>

```cj
public operator func !=(rhs: RTimer): Bool
```
检查两个RTimer实例是否实际上不同。

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|RTimer||

<h3 id="func-==rtimer">func ==(RTimer)</h3>

```cj
public operator func ==(rhs: RTimer): Bool
```
检查两个RTimer实例是否实际上是同一个。

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|RTimer||

<h3 id="func-afterduration-optionduration">func after(Duration,()->Option<Duration>)</h3>

```cj
public static func after(delay: Duration, task:() -> Option < Duration >): RTimer
```


创建一个定时器，与其关联的任务被调度执行的次数取决于其返回值。
如果 @p delay 持续时间小于 `Duration.Zero`，则关联任务将被立即调度执行。
如果 @p task 返回 `Option.None`，定时器将停止调度任务运行；
如果返回 `Option.Some(v)` 且 `v > Duration.Zero`，则下一次运行前的最小间隔将被设置为 v；
否则，关联任务将被立即调度执行。

参数: 

|名称|类型|描述|
|---|---|---|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|task|()->Option<Duration>|由定时器调度执行的关联任务。|

返回: 

- 一个 RTimer 实例。
<h3 id="func-cancel">func cancel()</h3>

```cj
public func cancel(): Unit
```


取消 RTimer，与其关联的任务将不再被调度执行。
如果在调用 `cancel` 时关联的任务正在运行，则取消操作不会中断当前正在运行的任务。
该方法不会阻塞当前线程。
多次调用 `cancel` 等同于只调用一次。

<h3 id="func-hashcode">func hashCode()</h3>

```cj
public func hashCode(): Int64
```
获取定时器 hash 码

<h3 id="func-onceduration-unit">func once(Duration,()->Unit)</h3>

```cj
public static func once(delay: Duration, task:() -> Unit): RTimer
```


创建一个一次性定时器，与其关联的任务只会被调度执行一次。
如果 @p delay 持续时间小于 `Duration.Zero`，则关联任务将被立即调度执行。

参数: 

|名称|类型|描述|
|---|---|---|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|

<h3 id="func-repeatdurationduration-unitcatchupstyle-unit">func repeat(Duration,Duration,()->Unit,CatchupStyle,?()->Unit)</h3>

```cj
public static func repeat(delay: Duration, interval: Duration, task:() -> Unit, style!: CatchupStyle = Burst, complete!:?() -> Unit = None): RTimer
```


创建一个周期性的定时器，与其关联的任务将被调度以重复执行。
如果 @p delay 持续时间小于 `Duration.Zero`，则关联任务将被立即调度执行。

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>对于UI动画而言，建议使用 CatchupStyle.Burst 模式</div>
参数: 

|名称|类型|描述|
|---|---|---|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|interval|Duration|相邻两次执行关联任务之间的最小时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|
|style|CatchupStyle|追赶模式，默认是Burst。|
|complete|?()->Unit|定时器结束前的回调。|

异常: 

- IllegalArgumentException 如果@pinterval小于或等于`Duration.Zero`时抛出。

<h3 id="func-repeatduringdurationdurationduration-unitcatchupstyle-unit">func repeatDuring(Duration,Duration,Duration,()->Unit,CatchupStyle,?()->Unit)</h3>

```cj
public static func repeatDuring(period: Duration, delay: Duration, interval: Duration, task:() -> Unit, style!: CatchupStyle = Burst, complete!:?() -> Unit = None): RTimer
```


创建一个周期性的定时器，与其关联的任务将被调度以重复执行。
如果 @p delay 时间点早于当前时间，则关联任务将被立即调度执行。

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>对于UI动画而言，建议使用 CatchupStyle.Burst 模式</div>
参数: 

|名称|类型|描述|
|---|---|---|
|period|Duration|自@pdelay起，关联任务可以被调度的最大持续时间。|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|interval|Duration|相邻两次执行关联任务之间的最小时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|
|style|CatchupStyle|追赶模式，默认是Burst。|
|complete|?()->Unit|定时器结束前的回调。|

异常: 

- IllegalArgumentException 当@pperiod小于或等于`Duration.Zero`，或者@pinterval小于或等于`Duration.Zero`时抛出。

<h3 id="func-repeattimesint64durationduration-unitcatchupstyle-unit">func repeatTimes(Int64,Duration,Duration,()->Unit,CatchupStyle,?()->Unit)</h3>

```cj
public static func repeatTimes(count: Int64, delay: Duration, interval: Duration, task:() -> Unit, style!: CatchupStyle = Burst, complete!:?() -> Unit = None): RTimer
```


创建一个周期性的定时器，与其关联的任务将被调度以重复执行。
如果 @p delay 时间小于 `Duration.Zero`，则关联任务将被立即调度执行。

<div style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>对于UI动画而言，建议使用 CatchupStyle.Burst 模式</div>
参数: 

|名称|类型|描述|
|---|---|---|
|count|Int64|与定时器关联的任务计划运行的次数。|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|interval|Duration|相邻两次执行关联任务之间的最小时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|
|style|CatchupStyle|追赶模式，默认是Burst。|
|complete|?()->Unit|定时器结束前的回调。|

异常: 

- IllegalArgumentException 当@pcount小于或等于0，或者@pinterval小于或等于`Duration.Zero`时抛出。

