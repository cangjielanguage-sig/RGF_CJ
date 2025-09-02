# 类
## class SolidColorBrush
```cj
public open class SolidColorBrush <: Brush
```
纯色画刷

<p style="background:oklch(98% 0 0);color:black;border-radius:.375rem;padding:8px;margin:8px;white-space:pre-wrap;box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);"><span style="text-shadow:2px 2px 4px rgba(0, 0, 0, 0.3);">💬 </span>设备相关资源</p>

### func getColor\(\)
```cj
public func getColor(): Color
```
获取画刷颜色

返回: 

- 颜色

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func init\(\)
```cj
public init()
```
创建空纯色画刷实例

### func setColor\(Float32\,Float32\,Float32\,Float32\)
```cj
public func setColor(r: Float32, g: Float32, b: Float32, a: Float32): Bool
```
设置画刷颜色

参数: 

|名称|类型|描述|
|---|---|---|
|r|Float32|0.0~1.0 红色|
|g|Float32|0.0~1.0 绿色|
|b|Float32|0.0~1.0 蓝色|
|a|Float32|0.0~1.0 透明度|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func setColor\(Color\)
```cj
public func setColor(color: Color): Bool
```
设置画刷颜色

参数: 

|名称|类型|描述|
|---|---|---|
|color|Color|颜色值|

返回: 

- 是否成功

异常: 

- 若请求时底层对象未创建，则抛出异常 

### func toString\(\)
```cj
public override open func toString(): String
```
转文本

返回: 

- 格式化文本对象本方法将内部内容转换为格式化字符串

