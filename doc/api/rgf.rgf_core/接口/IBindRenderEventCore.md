# 接口
## interface IBindRenderEventCore
```cj
public interface IBindRenderEventCore
```
绑定式窗口渲染事件核心

### prop bindCreateDeviceResources: Option <\(\) \-> Bool >
```cj
mut prop bindCreateDeviceResources: Option <() -> Bool >
```
绑定式事件 - 创建设备相关/渲染相关资源

### prop bindDestroyDeviceResources: Option <\(\) \-> Bool >
```cj
mut prop bindDestroyDeviceResources: Option <() -> Bool >
```
绑定式事件 - 销毁设备相关/渲染相关资源

### prop bindOnPaint: Option <\(wRect: Rect\) \-> Unit >
```cj
mut prop bindOnPaint: Option <(wRect: Rect) -> Unit >
```
绑定式事件 - 绘制

