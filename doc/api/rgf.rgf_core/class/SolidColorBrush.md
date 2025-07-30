# 类

<h2 id="class-SolidColorBrush">class SolidColorBrush</h2>

纯色画刷
> 设备相关资源

- 代码

```cj
public open class SolidColorBrush <: Brush
```
<h3 id="func-getColor">func getColor()</h3>

获取画刷颜色
- 返回

|描述|
|---|
|颜色|
- 代码

```cj
public func getColor(): Color
```
<h3 id="func-init">func init()</h3>

创建空纯色画刷实例
- 代码

```cj
public init()
```
<h3 id="func-setColorFloat32Float32Float32Float32">func setColor(Float32,Float32,Float32,Float32)</h3>

设置画刷颜色
- 参数

|名称|类型|描述|
|---|---|---|
|r|Float32|0.0~1.0红色|
|g|Float32|0.0~1.0绿色|
|b|Float32|0.0~1.0蓝色|
|a|Float32|0.0~1.0透明度|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setColor(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```
<h3 id="func-setColorColor">func setColor(Color)</h3>

设置画刷颜色
- 参数

|名称|类型|描述|
|---|---|---|
|color|Color|颜色值|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func setColor(color: Color): Bool
```
<h3 id="func-toString">func toString()</h3>

转文本
- 返回

|描述|
|---|
|格式化文本对象本方法将内部内容转换为格式化字符串|
- 代码

```cj
public override open func toString(): String
```
