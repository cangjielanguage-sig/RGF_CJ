# 类
## class RTimer
```cj
public class RTimer <: Hashable & Equatable < RTimer >
```
RGF定时器

### func \!\=\(RTimer\)
```cj
public operator func !=(rhs: RTimer): Bool
```
检查两个RTimer实例是否实际上不同。

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|RTimer||

### func \=\=\(RTimer\)
```cj
public operator func ==(rhs: RTimer): Bool
```
检查两个RTimer实例是否实际上是同一个。

参数: 

|名称|类型|描述|
|---|---|---|
|rhs|RTimer||

### func after\(Duration\,\(\)\-\>Option\<Duration\>\)
```cj
public static func after(delay: Duration, task:() -> Option < Duration >): RTimer
```
创建一个延迟定时器

参数: 

|名称|类型|描述|
|---|---|---|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|task|()->Option<Duration>|由定时器调度执行的关联任务。|

返回: 

- 一个 RTimer 实例。

### func cancel\(\)
```cj
public func cancel(): Unit
```
及时取消当前定时器

### func hashCode\(\)
```cj
public func hashCode(): Int64
```
获取定时器 hash 码

### func once\(Duration\,\(\)\-\>Unit\)
```cj
public static func once(delay: Duration, task:() -> Unit): RTimer
```
创建一个单次调用定时器

参数: 

|名称|类型|描述|
|---|---|---|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|

### func repeatDuring\(Duration\,Duration\,Duration\,\(\)\-\>Unit\,CatchupStyle\,\?\(\)\-\>Unit\)
```cj
public static func repeatDuring(period: Duration, delay: Duration, interval: Duration, task:() -> Unit, style!: CatchupStyle = Burst, complete!:?() -> Unit = None): RTimer
```
创建一个重复一定时间的定时器

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>对于UI动画而言，建议使用 CatchupStyle.Burst 模式</p>

参数: 

|名称|类型|描述|
|---|---|---|
|period|Duration|自 @p delay 起，关联任务可以被调度的最大持续时间。|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|interval|Duration|相邻两次执行关联任务之间的最小时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|
|style|CatchupStyle|追赶模式，默认是 Burst。|
|complete|?()->Unit|定时器结束前的回调。|

异常: 

- IllegalArgumentException 当 @p period 小于或等于 `Duration.Zero`，
或者 @p interval 小于或等于 `Duration.Zero` 时抛出。

### func repeatTimes\(Int64\,Duration\,Duration\,\(\)\-\>Unit\,CatchupStyle\,\?\(\)\-\>Unit\)
```cj
public static func repeatTimes(count: Int64, delay: Duration, interval: Duration, task:() -> Unit, style!: CatchupStyle = Burst, complete!:?() -> Unit = None): RTimer
```
创建一个重复一定次数的定时器

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>对于UI动画而言，建议使用 CatchupStyle.Burst 模式</p>

参数: 

|名称|类型|描述|
|---|---|---|
|count|Int64|与定时器关联的任务计划运行的次数。|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|interval|Duration|相邻两次执行关联任务之间的最小时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|
|style|CatchupStyle|追赶模式，默认是 Burst。|
|complete|?()->Unit|定时器结束前的回调。|

异常: 

- IllegalArgumentException 当 @p count 小于或等于 0，
或者 @p interval 小于或等于 `Duration.Zero` 时抛出。

### func repeat\(Duration\,Duration\,\(\)\-\>Unit\,CatchupStyle\,\?\(\)\-\>Unit\)
```cj
public static func repeat(delay: Duration, interval: Duration, task:() -> Unit, style!: CatchupStyle = Burst, complete!:?() -> Unit = None): RTimer
```
创建一个不断重复的定时器

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>对于UI动画而言，建议使用 CatchupStyle.Burst 模式</p>

参数: 

|名称|类型|描述|
|---|---|---|
|delay|Duration|从当前时间到首次调度关联任务运行的时间间隔。|
|interval|Duration|相邻两次执行关联任务之间的最小时间间隔。|
|task|()->Unit|由定时器调度执行的关联任务。|
|style|CatchupStyle|追赶模式，默认是 Burst。|
|complete|?()->Unit|定时器结束前的回调。|

异常: 

- IllegalArgumentException 如果 @p interval 小于或等于 `Duration.Zero` 时抛出。

