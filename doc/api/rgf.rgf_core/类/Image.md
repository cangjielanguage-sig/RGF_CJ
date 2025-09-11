# 类
## class Image
```cj
public abstract class Image <: SfcSubObjBase
```
图像父类

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func getDpiX\(\)
```cj
public open func getDpiX(): Float32
```
获取图像横向DPI

返回: 

- DPI

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getDpiY\(\)
```cj
public open func getDpiY(): Float32
```
获取图像纵向DPI

返回: 

- DPI

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getHeight\(\)
```cj
public open func getHeight(): Float32
```
获取图像高度

返回: 

- 高度

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getRect\(\)
```cj
public func getRect(): Rect
```
获取图像矩形

返回: 

- 矩形

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getSize\(\)
```cj
public func getSize(): Size
```
获取图像尺寸

返回: 

- 尺寸

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func getWidth\(\)
```cj
public open func getWidth(): Float32
```
获取图像宽度

返回: 

- 宽度

异常: 

- 若请求时底层对象未创建，则抛出异常 

