# 类

<h2 id="class-lineargradientbrush">class LinearGradientBrush</h2>

```cj
public open class LinearGradientBrush <: Brush
```
线性渐变画刷
<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

<h3 id="func-getgammacorrection">func getGammaCorrection()</h3>

```cj
public func getGammaCorrection(): Bool
```
是否启用伽马校正

返回: 

- 是否启用

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-getrectangle">func getRectangle()</h3>

```cj
public func getRectangle(): FRect
```
获取矩形

返回: 

- 矩形

异常: 

- 若请求时底层对象未创建，则抛出异常 

<h3 id="func-init">func init()</h3>

```cj
public init()
```
创建空线性渐变实例

<h3 id="func-tostring">func toString()</h3>

```cj
public override open func toString(): String
```
转文本

返回: 

- 格式化文本对象本方法将内部内容转换为格式化字符串

