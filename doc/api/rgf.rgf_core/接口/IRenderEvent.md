# 接口

<h2 id="interface-irenderevent">interface IRenderEvent</h2>

```cj
public interface IRenderEvent
```
窗口渲染事件
<h3 id="func-createdeviceresources">func createDeviceResources()</h3>

```cj
func createDeviceResources(): Bool
```
事件 - 创建设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放</p>

<h3 id="func-destroydeviceresources">func destroyDeviceResources()</h3>

```cj
func destroyDeviceResources(): Bool
```
事件 - 销毁设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源</p>

<h3 id="func-onpaintrect">func onPaint(Rect)</h3>

```cj
func onPaint(wRect: Rect): Unit
```
事件 - 绘制

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当窗口需要重新绘制时，会通过本事件传递需要重绘的部分</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Rect|需要重绘的矩形|

<h3 id="func-renderercreatedsurface">func rendererCreated(Surface)</h3>

```cj
func rendererCreated(cSfc: Surface): Unit
```
事件 - 渲染表面已创建

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面创建后，但此时设备相关资源尚未创建</p>

参数: 

|名称|类型|描述|
|---|---|---|
|cSfc|Surface|渲染表面对象(在后续事件中通过surface成员变量访问)|

<h3 id="func-rendererdestroyed">func rendererDestroyed()</h3>

```cj
func rendererDestroyed(): Unit
```
事件 - 窗口渲染表面将释放

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面即将创建前，此时设备相关资源已经释放</p>

