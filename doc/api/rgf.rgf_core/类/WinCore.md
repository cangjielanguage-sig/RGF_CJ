# 类
## class WinCore
```cj
public open class WinCore <: WinPure
```
RGF窗口核心（继承 WinPure，具备渲染能力）

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>持有渲染表面与渲染相关成员，覆写 WinPure 的渲染接口事件提供真实渲染行为</p>

### func createDeviceResources\(\)
```cj
public override open func createDeviceResources(): Bool
```
事件 - 创建设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放</p>

### func destroyDeviceResources\(\)
```cj
public override open func destroyDeviceResources(): Bool
```
事件 - 销毁设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源</p>

### func drawAsyn\(Option<Rect>\)
```cj
public func drawAsyn(wRect!: Option < Rect >= Option.None): Bool
```
调用渲染（异步）

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数适合在其它系统线程触发UI线程窗口重绘时使用</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形 (留空表示全量重绘)|

返回: 

- 是否成功调用

### func draw\(Option<Rect>\)
```cj
@When[debug]
public func draw(wRect!: Option < Rect >= Option.None): Bool
```
调用渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形 (留空表示全量重绘)|

返回: 

- 是否成功调用

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func draw\(Option<Rect>\)
```cj
@When[! debug]
public func draw(wRect!: Option < Rect >= Option.None): Bool
```
调用渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>调用成功并不代表渲染次数加一，为了确保渲染线程安全，当并发渲染请求过多时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形 (留空表示全量重绘)|

返回: 

- 是否成功调用

### func init\(\)
```cj
public init()
```
初始化类

### func isRenderingAllowed\(\)
```cj
public func isRenderingAllowed(): Bool
```
当前窗口是否允许渲染

返回: 

- 是否允许渲染

### func onPaint\(Rect\)
```cj
public override open func onPaint(wRect: Rect): Unit
```
事件 - 绘制

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当窗口需要重新绘制时，会通过本事件传递需要重绘的部分</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Rect|需要重绘的矩形|

### func rendererCreated\(Surface\)
```cj
public override open func rendererCreated(cSfc: Surface): Unit
```
事件 - 渲染表面已创建

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面创建后，但此时设备相关资源尚未创建</p>

参数: 

|名称|类型|描述|
|---|---|---|
|cSfc|Surface|渲染表面对象 (在后续事件中通过 surface 成员变量访问)|

### func rendererDestroy\(\)
```cj
public override open func rendererDestroy(): Unit
```
事件 - 窗口渲染表面将释放

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面即将销毁前，此时设备相关资源已经释放</p>

### let surface
```cj
public let surface: Surface = Surface()
```
窗口渲染表面

