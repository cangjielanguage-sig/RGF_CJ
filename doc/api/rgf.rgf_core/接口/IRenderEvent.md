# 接口
## interface IRenderEvent
```cj
public interface IRenderEvent <: IRenderEventCore
```
窗口渲染事件

### func rendererCreated\(Surface\)
```cj
func rendererCreated(cSfc: Surface): Unit
```
事件 - 渲染表面已创建

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面创建后，但此时设备相关资源尚未创建</p>

参数: 

|名称|类型|描述|
|---|---|---|
|cSfc|Surface|渲染表面对象 (在后续事件中通过 surface 成员变量访问)|

### func rendererDestroyed\(\)
```cj
func rendererDestroyed(): Unit
```
事件 - 窗口渲染表面将释放

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>本事件触发在渲染表面即将创建前，此时设备相关资源已经释放</p>

