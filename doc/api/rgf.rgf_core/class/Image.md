# 类

<h2 id="class-image">class Image</h2>

```cj
public abstract class Image <: SfcSubObjBase
```
图像父类
> 设备相关资源

<h3 id="func-getdpix">func getDpiX()</h3>

```cj
public open func getDpiX(): Float32
```
获取图像横向DPI

返回: 

- DPI
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-getdpiy">func getDpiY()</h3>

```cj
public open func getDpiY(): Float32
```
获取图像纵向DPI

返回: 

- DPI
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-getheight">func getHeight()</h3>

```cj
public open func getHeight(): Float32
```
获取图像高度

返回: 

- 高度
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-getrect">func getRect()</h3>

```cj
public func getRect(): Rect
```
获取图像矩形

返回: 

- 矩形
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-getwidth">func getWidth()</h3>

```cj
public open func getWidth(): Float32
```
获取图像宽度

返回: 

- 宽度
异常: 

-  若请求时底层对象未创建，则抛出异常 

