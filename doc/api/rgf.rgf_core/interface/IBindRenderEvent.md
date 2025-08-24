# 接口

<h2 id="interface-ibindrenderevent">interface IBindRenderEvent</h2>

```cj
public interface IBindRenderEvent
```
绑定式窗口渲染事件
<h3 id="prop-bindcreatedeviceresources-option---bool-">prop bindCreateDeviceResources: Option <() -> Bool ></h3>

```cj
mut prop bindCreateDeviceResources: Option <() -> Bool >
```
绑定式事件 - 创建设备相关/渲染相关资源
<h3 id="prop-binddestroydeviceresources-option---bool-">prop bindDestroyDeviceResources: Option <() -> Bool ></h3>

```cj
mut prop bindDestroyDeviceResources: Option <() -> Bool >
```
绑定式事件 - 销毁设备相关/渲染相关资源
<h3 id="prop-bindonpaint-option-wrect-rect---unit-">prop bindOnPaint: Option <(wRect: Rect) -> Unit ></h3>

```cj
mut prop bindOnPaint: Option <(wRect: Rect) -> Unit >
```
绑定式事件 - 绘制
<h3 id="prop-bindrenderercreated-option-csfc-surface---unit-">prop bindRendererCreated: Option <(cSfc: Surface) -> Unit ></h3>

```cj
mut prop bindRendererCreated: Option <(cSfc: Surface) -> Unit >
```
绑定式事件 - 渲染表面已创建
<h3 id="prop-bindrendererdestroyed-option---unit-">prop bindRendererDestroyed: Option <() -> Unit ></h3>

```cj
mut prop bindRendererDestroyed: Option <() -> Unit >
```
绑定式事件 - 窗口渲染表面将释放
