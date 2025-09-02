# 接口
## interface IBindRenderEvent
```cj
public interface IBindRenderEvent
```
绑定式窗口渲染事件

### prop bindCreateDeviceResources\: Option \<\(\) \-\> Bool \>
```cj
mut prop bindCreateDeviceResources: Option <() -> Bool >
```
绑定式事件 - 创建设备相关/渲染相关资源

### prop bindDestroyDeviceResources\: Option \<\(\) \-\> Bool \>
```cj
mut prop bindDestroyDeviceResources: Option <() -> Bool >
```
绑定式事件 - 销毁设备相关/渲染相关资源

### prop bindOnPaint\: Option \<\(wRect\: Rect\) \-\> Unit \>
```cj
mut prop bindOnPaint: Option <(wRect: Rect) -> Unit >
```
绑定式事件 - 绘制

### prop bindRendererCreated\: Option \<\(cSfc\: Surface\) \-\> Unit \>
```cj
mut prop bindRendererCreated: Option <(cSfc: Surface) -> Unit >
```
绑定式事件 - 渲染表面已创建

### prop bindRendererDestroyed\: Option \<\(\) \-\> Unit \>
```cj
mut prop bindRendererDestroyed: Option <() -> Unit >
```
绑定式事件 - 窗口渲染表面将释放

