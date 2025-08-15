# 类

<h2 id="class-bindsurface">class BindSurface</h2>

绑定式渲染表面
- 代码

```cj
public open class BindSurface <: SurfaceCore
```
<h3 id="func-bindcontextrgfhdcint32int32substratefloat32float32">func bind(Context,RgfHdc,Int32,Int32,Substrate,Float32,Float32)</h3>

绑定
- 参数

|名称|类型|描述|
|---|---|---|
|token|Context|Rgf全局上下文(令牌)|
|hdc|RgfHdc|设备上下文|
|width|Int32|宽度|
|height|Int32|高度|
|substrate|Substrate|底层技术(推荐:Direct2D)|
|dpiX|Float32|横向DPI|
|dpiY|Float32|纵向DPI|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public open func bind(token: Context, hdc: RgfHdc, width: Int32, height: Int32, substrate!: Substrate, dpiX!: Float32, dpiY!: Float32): Bool
```
<h3 id="func-bindcontextrgfhdcsizesubstratefloat32float32">func bind(Context,RgfHdc,Size,Substrate,Float32,Float32)</h3>

绑定
- 参数

|名称|类型|描述|
|---|---|---|
|token|Context|Rgf全局上下文(令牌)|
|hdc|RgfHdc|设备上下文|
|size|Size|尺寸|
|substrate|Substrate|底层技术(推荐:Direct2D)|
|dpiX|Float32|横向DPI|
|dpiY|Float32|纵向DPI|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public open func bind(token: Context, hdc: RgfHdc, size: Size, substrate!: Substrate, dpiX!: Float32, dpiY!: Float32): Bool
```
<h3 id="func-blendint32int32int32int32int32int32int32int32float32">func blend(Int32,Int32,Int32,Int32,Int32,Int32,Int32,Int32,Float32)</h3>

混合渲染
- 参数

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
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
@When[debug]
public open func blend(destX: Int32, destY: Int32, destW: Int32, destH: Int32, srcX: Int32, srcY: Int32, srcW: Int32, srcH: Int32, alpha!: Float32): Bool
```
<h3 id="func-blendint32int32int32int32int32int32int32int32float32">func blend(Int32,Int32,Int32,Int32,Int32,Int32,Int32,Int32,Float32)</h3>

混合渲染
- 参数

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
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
@When[! debug]
public open func blend(destX: Int32, destY: Int32, destW: Int32, destH: Int32, srcX: Int32, srcY: Int32, srcW: Int32, srcH: Int32, alpha!: Float32): Bool
```
<h3 id="func-blendrectrectfloat32">func blend(Rect,Rect,Float32)</h3>

混合渲染
> 本函数仅在调试模式下输出异常

- 参数

|名称|类型|描述|
|---|---|---|
|destRect|Rect|目标矩形|
|srcRect|Rect|源矩形|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public open func blend(destRect: Rect, srcRect: Rect, alpha!: Float32): Bool
```
<h3 id="func-blendfrectfrectfloat32">func blend(FRect,FRect,Float32)</h3>

混合渲染
> 本函数仅在调试模式下输出异常

- 参数

|名称|类型|描述|
|---|---|---|
|destRect|FRect|目标浮点矩形|
|srcRect|FRect|源浮点矩形|
|alpha|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public open func blend(destRect: FRect, srcRect: FRect, alpha!: Float32): Bool
```
<h3 id="func-createdeviceresources">func createDeviceResources()</h3>

创建设备/渲染相关资源
- 代码

```cj
public open func createDeviceResources(): Bool
```
<h3 id="func-destroydeviceresources">func destroyDeviceResources()</h3>

销毁设备/渲染相关资源
- 代码

```cj
public open func destroyDeviceResources(): Bool
```
<h3 id="func-drawoptionrect">func draw(Option<Rect>)</h3>

调用渲染
> 调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染

- 参数

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形(留空表示全量重绘)|
- 返回

|描述|
|---|
|是否成功调用|
- 代码

```cj
@When[debug]
public open func draw(wRect: Option < Rect >): Bool
```
<h3 id="func-drawoptionrect">func draw(Option<Rect>)</h3>

调用渲染
> 调用成功并不代表渲染次数加一，为了确保渲染线程安全，当高并发渲染和窗口尺寸调整时，会抛弃跳过冲突的部分渲染，仅保留最近一次渲染请求等待渲染

- 参数

|名称|类型|描述|
|---|---|---|
|wRect|Option<Rect>|需要重绘的矩形(留空表示全量重绘)|
- 返回

|描述|
|---|
|是否成功调用|
- 代码

```cj
@When[! debug]
public open func draw(wRect: Option < Rect >): Bool
```
<h3 id="func-init">func init()</h3>

创建空绑定式渲染表面实例
- 代码

```cj
public init()
```
<h3 id="func-listencreatedeviceresources-boolbool">func listenCreateDeviceResources(()->(Bool,Bool))</h3>

监听式事件 - 创建设备相关/渲染相关资源
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->(Bool,Bool)||
- 代码

```cj
public func listenCreateDeviceResources(callback:() ->(Bool, Bool))
```
<h3 id="func-listendestroydeviceresources-boolbool">func listenDestroyDeviceResources(()->(Bool,Bool))</h3>

监听式事件 - 销毁设备相关/渲染相关资源
- 参数

|名称|类型|描述|
|---|---|---|
|callback|()->(Bool,Bool)||
- 代码

```cj
public func listenDestroyDeviceResources(callback:() ->(Bool, Bool))
```
<h3 id="func-listenonpaintrect-bool">func listenOnPaint((Rect)->Bool)</h3>

监听式事件 - 绘制
- 参数

|名称|类型|描述|
|---|---|---|
|callback|(Rect)->Bool||
- 代码

```cj
public func listenOnPaint(callback:(wRect: Rect) -> Bool)
```
<h3 id="func-onpaintrect">func onPaint(Rect)</h3>

绘制窗口
- 参数

|名称|类型|描述|
|---|---|---|
|wRect|Rect||
- 代码

```cj
public open func onPaint(wRect: Rect): Unit
```
<h3 id="func-release">func release()</h3>

释放对象
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public override open func release(): Bool
```
<h3 id="func-resetint32int32">func reset(Int32,Int32)</h3>

重置尺寸
- 参数

|名称|类型|描述|
|---|---|---|
|width|Int32|宽度|
|height|Int32|高度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public open func reset(width: Int32, height: Int32): Bool
```
<h3 id="func-resetsize">func reset(Size)</h3>

重置尺寸
- 参数

|名称|类型|描述|
|---|---|---|
|size|Size|尺寸|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public open func reset(size: Size): Bool
```
<h3 id="prop-surface-surfacecore">prop surface: SurfaceCore</h3>

渲染表面
- 代码

```cj
public prop surface: SurfaceCore
```
