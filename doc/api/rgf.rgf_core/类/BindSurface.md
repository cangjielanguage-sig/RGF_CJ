# 类
## class BindSurface
```cj
public open class BindSurface <: SurfaceCore
```
绑定式渲染表面

### func bind\(Context\,RgfHdc\,Int32\,Int32\,Substrate\,Float32\,Float32\)
```cj
public open func bind(token: Context, hdc: RgfHdc, width: Int32, height: Int32, substrate!: Substrate, dpiX!: Float32, dpiY!: Float32): Bool
```
绑定

参数: 

|名称|类型|描述|
|---|---|---|
|token|Context|Rgf全局上下文(令牌)|
|hdc|RgfHdc|设备上下文|
|width|Int32|宽度|
|height|Int32|高度|
|substrate|Substrate|底层技术 (推荐:Direct2D)|
|dpiX|Float32|横向DPI|
|dpiY|Float32|纵向DPI|

返回: 

- 是否成功

### func bind\(Context\,RgfHdc\,Size\,Substrate\,Float32\,Float32\)
```cj
public open func bind(token: Context, hdc: RgfHdc, size: Size, substrate!: Substrate, dpiX!: Float32, dpiY!: Float32): Bool
```
绑定

参数: 

|名称|类型|描述|
|---|---|---|
|token|Context|Rgf全局上下文(令牌)|
|hdc|RgfHdc|设备上下文|
|size|Size|尺寸|
|substrate|Substrate|底层技术 (推荐:Direct2D)|
|dpiX|Float32|横向DPI|
|dpiY|Float32|纵向DPI|

返回: 

- 是否成功

### func blend\(Int32\,Int32\,Int32\,Int32\,Int32\,Int32\,Int32\,Int32\,Float32\)
```cj
@When[debug]
public open func blend(destX: Int32, destY: Int32, destW: Int32, destH: Int32, srcX: Int32, srcY: Int32, srcW: Int32, srcH: Int32, alpha!: Float32): Bool
```
混合渲染

参数: 

|名称|类型|描述|
|---|---|---|
|destX|Int32|目标左边|
|destY|Int32|目标顶边|
|destW|Int32||
|destH|Int32||
|srcX|Int32|源左边|
|srcY|Int32|源顶边|
|srcW|Int32||
|srcH|Int32||
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func blend\(Int32\,Int32\,Int32\,Int32\,Int32\,Int32\,Int32\,Int32\,Float32\)
```cj
@When[! debug]
public open func blend(destX: Int32, destY: Int32, destW: Int32, destH: Int32, srcX: Int32, srcY: Int32, srcW: Int32, srcH: Int32, alpha!: Float32): Bool
```
混合渲染

参数: 

|名称|类型|描述|
|---|---|---|
|destX|Int32|目标左边|
|destY|Int32|目标顶边|
|destW|Int32||
|destH|Int32||
|srcX|Int32|源左边|
|srcY|Int32|源顶边|
|srcW|Int32||
|srcH|Int32||
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

### func blend\(Rect\,Rect\,Float32\)
```cj
public open func blend(destRect: Rect, srcRect: Rect, alpha!: Float32): Bool
```
混合渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数仅在调试模式下输出异常</p>

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func blend\(FRect\,FRect\,Float32\)
```cj
public open func blend(destRect: FRect, srcRect: FRect, alpha!: Float32): Bool
```
混合渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本函数仅在调试模式下输出异常</p>

参数: 

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func createDeviceResources\(\)
```cj
public open func createDeviceResources(): Bool
```
创建设备/渲染相关资源

### func destroyDeviceResources\(\)
```cj
public open func destroyDeviceResources(): Bool
```
销毁设备/渲染相关资源

### func draw\(Option\<Rect\>\)
```cj
@When[debug]
public open func draw(wRect: Option < Rect >): Bool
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

### func draw\(Option\<Rect\>\)
```cj
@When[! debug]
public open func draw(wRect: Option < Rect >): Bool
```
调用渲染

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染</p>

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
创建空绑定式渲染表面实例

### func listenCreateDeviceResources\(\(\)\-\>\(Bool\,Bool\)\)
```cj
public func listenCreateDeviceResources(callback:() ->(Bool, Bool))
```
监听式事件 - 创建设备相关/渲染相关资源

参数: 

|名称|类型|描述|
|---|---|---|
|callback|()->(Bool,Bool)||

### func listenDestroyDeviceResources\(\(\)\-\>\(Bool\,Bool\)\)
```cj
public func listenDestroyDeviceResources(callback:() ->(Bool, Bool))
```
监听式事件 - 销毁设备相关/渲染相关资源

参数: 

|名称|类型|描述|
|---|---|---|
|callback|()->(Bool,Bool)||

### func listenOnPaint\(\(Rect\)\-\>Bool\)
```cj
public func listenOnPaint(callback:(wRect: Rect) -> Bool)
```
监听式事件 - 绘制

参数: 

|名称|类型|描述|
|---|---|---|
|callback|(Rect)->Bool||

### func onPaint\(Rect\)
```cj
public open func onPaint(wRect: Rect): Unit
```
绘制窗口

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Rect||

### func release\(\)
```cj
public override open func release(): Bool
```
释放对象

返回: 

- 是否成功

### func reset\(Int32\,Int32\)
```cj
public open func reset(width: Int32, height: Int32): Bool
```
重置尺寸

参数: 

|名称|类型|描述|
|---|---|---|
|width|Int32|宽度|
|height|Int32|高度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func reset\(Size\)
```cj
public open func reset(size: Size): Bool
```
重置尺寸

参数: 

|名称|类型|描述|
|---|---|---|
|size|Size|尺寸|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### prop surface\: SurfaceCore
```cj
public prop surface: SurfaceCore
```
渲染表面

