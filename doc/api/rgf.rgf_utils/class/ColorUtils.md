# 类

<h2 id="class-colorutils">class ColorUtils</h2>

色彩工具类
- 代码

```cj
public class ColorUtils
```
<h3 id="func-lerpcolorcolorfloat32">func lerp(Color,Color,Float32)</h3>

色彩线性差值
- 参数

|名称|类型|描述|
|---|---|---|
|color1|Color|色彩1|
|color2|Color|色彩2|
|t|Float32|步值[0,1]|
- 返回

|描述|
|---|
|插值后的浮点色彩值|
- 代码

```cj
public static func lerp(color1: Color, color2: Color, t: Float32): Color
```
