# 接口
## interface IBindRenderEvent
```cj
public interface IBindRenderEvent <: IBindRenderEventCore
```
绑定式窗口渲染事件

### prop bindRendererCreated: Option <\(cSfc: Surface\) \-> Unit >
```cj
mut prop bindRendererCreated: Option <(cSfc: Surface) -> Unit >
```
绑定式事件 - 渲染表面已创建

### prop bindRendererDestroyed: Option <\(\) \-> Unit >
```cj
mut prop bindRendererDestroyed: Option <() -> Unit >
```
绑定式事件 - 窗口渲染表面将释放

