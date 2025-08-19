# 类

<h2 id="class-lineargradientbrush">class LinearGradientBrush</h2>

```cj
public open class LinearGradientBrush <: Brush
```
线性渐变画刷
> 设备相关资源

<h3 id="func-getgammacorrection">func getGammaCorrection()</h3>

```cj
public func getGammaCorrection(): Bool
```
是否启用伽马校正

返回: 

- 是否启用
异常: 

-  若请求时底层对象未创建，则抛出异常 

<h3 id="func-getrectangle">func getRectangle()</h3>

```cj
public func getRectangle(): FRect
```
获取矩形

返回: 

- 矩形
异常: 

-  若请求时底层对象未创建，则抛出异常 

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
