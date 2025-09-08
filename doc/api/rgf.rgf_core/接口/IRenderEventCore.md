# 接口
## interface IRenderEventCore
```cj
public interface IRenderEventCore
```
窗口渲染事件核心

### func createDeviceResources\(\)
```cj
func createDeviceResources(): Bool
```
事件 - 创建设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应确保此处创建的资源被正确释放</p>

### func destroyDeviceResources\(\)
```cj
func destroyDeviceResources(): Bool
```
事件 - 销毁设备相关/渲染相关资源

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件为核心生命周期，此事件有可能会在一个窗口周期中被多次调用，开发者应在此处销毁核心生命周期中的设备资源</p>

### func onPaint\(Rect\)
```cj
func onPaint(wRect: Rect): Unit
```
事件 - 绘制

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>当窗口需要重新绘制时，会通过本事件传递需要重绘的部分</p>

参数: 

|名称|类型|描述|
|---|---|---|
|wRect|Rect|需要重绘的矩形|

