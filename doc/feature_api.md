# RGF 编程接口(API)

-- 窗口相关 --

1. [WinCore](./api/window/WinCore.md)(核心窗口)
2. [WinBase](./api/window/WinBase.md)(基础窗口)

-- 渲染相关(设备无关资源) --

1. [MemBitmap](./api/devIndepRes/MemBitmap.md)(内存位图)
2. [Matrix](./api/devIndepRes/Matrix.md)(矩阵)

-- 渲染相关(设备相关资源) --

1. [Image](./api/devRes/Image.md)(图像)
2. [Bitmap](./api/devRes/Bitmap.md)(位图)
3. [Layer](./api/devRes/Layer.md)(图层)
4. [Brush](./api/devRes/Brush.md)(画刷)
5. [BitmapBrush](./api/devRes/BitmapBrush.md)(位图画刷)
6. [LinearGradientBrush](./api/devRes/LinearGradientBrush.md)(线性渐变画刷)
7. [SolidColorBrush](./api/devRes/SolidColorBrush.md)(纯色画刷)
8. [Path](./api/devRes/Path.md)(路径)
9. [StrokeStyle](./api/devRes/StrokeStyle.md)(线段风格)
10. [TextCore](./api/devRes/TextCore.md)(文本渲染核心)
11. [TextInlineObj](./api/devRes/TextInlineObj.md)(文本内联对象)
12. [TextFormat](./api/devRes/TextFormat.md)(文本格式)
13. [TextLayout](./api/devRes/TextLayout.md)(文本布局)

-- 渲染表面 --

1. [Surface](./api/renderer/Surface.md)(渲染表面)
2. [BindSurface](./api/renderer/BindSurface.md)(绑定式渲染表面)

-- 接口 --

1. [IDraw](./api/interface/IDraw.md)(绘制内容接口)
2. [ICreater](./api/interface/ICreater.md)(绘制创建者接口)
3. [IEvent](./api/interface/IEvent.md)(事件方法接口)
3. [IWinMethod](./api/interface/IWinMethod.md)(窗口基本方法接口)

-- 工具 --

1. [ColorUtils](./api/utils/ColorUtils.md)(色彩运算)
2. [RectUtils](./api/utils/RectUtils.md)(矩形运算)

-- 结构 -- 

1. Size(尺寸)
2. Rect(矩形)
3. Point(点位)
4. FRect(浮点矩形)
5. Color(浮点色彩)
6. FPoint(浮点点位)
7. Matrix3X3(3X3矩阵)
8. ColorPct(百分比色彩)
9. Context(RGF上下文)
10. WinContext(窗口上下文)