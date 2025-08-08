# RGF 编程接口(API)

## RGF API分类

1. [窗口核心功能](./api/rgf.rgf_core/readme.md)
2. [窗口宏](./api/rgf.rgf_core.macros/readme.md)
3. [鼠标](./api/rgf.rgf_cursor/readme.md)
4. [小图标](./api/rgf.rgf_icon/readme.md)
5. [菜单](./api/rgf.rgf_menu/readme.md)
6. [工具](./api/rgf.rgf_utils/readme.md)
7. [Win32_常用](./api/rgf.win_def/readme.md)
8. [Win32_输入法](./api/rgf.win_imm/readme.md)


## RGF 核心API

### 窗口类

|  名称   | 描述  |
|  ----  | ----  |
|[WinBase](./api/rgf.rgf_core/class/WinBase.md#class-WinBase)|基础窗口类|
|[WinCore](./api/rgf.rgf_core/class/WinCore.md#class-WinCore)|RGF窗口核心|

### 渲染相关

#### 渲染表面

|  名称   | 描述  |
|  ----  | ----  |
|[Surface](./api/rgf.rgf_core/class/Surface.md#class-Surface)|窗口渲染表面|
|[BindSurface](./api/rgf.rgf_core/class/BindSurface.md#class-BindSurface)|绑定式渲染表面|

#### (设备无关资源)

|  名称   | 描述  |
|  ----  | ----  |
|[MemBitmap](./api/rgf.rgf_core/class/MemBitmap.md#class-MemBitmap)|内存位图|
|[Matrix](./api/rgf.rgf_core/class/Matrix.md#class-Matrix)|矩阵|

#### (设备相关资源)

|  名称   | 描述  |
|  ----  | ----  |
|[Image](./api/rgf.rgf_core/class/Image.md#class-Image)|图像父类|
|[Bitmap](./api/rgf.rgf_core/class/Bitmap.md#class-Bitmap)|位图|
|[Layer](./api/rgf.rgf_core/class/Layer.md#class-Layer)|图层|
|[Brush](./api/rgf.rgf_core/class/Brush.md#class-Brush)|画刷父类|
|[BitmapBrush](./api/rgf.rgf_core/class/BitmapBrush.md#class-BitmapBrush)|位图画刷|
|[LinearGradientBrush](./api/rgf.rgf_core/class/LinearGradientBrush.md#class-LinearGradientBrush)|线性渐变画刷|
|[SolidColorBrush](./api/rgf.rgf_core/class/SolidColorBrush.md#class-SolidColorBrush)|纯色画刷|
|[Path](./api/rgf.rgf_core/class/Path.md#class-Path)|路径|
|[StrokeStyle](./api/rgf.rgf_core/class/StrokeStyle.md#class-StrokeStyle)|笔划风格|
|[TextCore](./api/rgf.rgf_core/class/TextCore.md#class-TextCore)|文本内核|
|[TextFormat](./api/rgf.rgf_core/class/TextFormat.md#class-TextFormat)|文本格式|
|[TextInlineObj](./api/rgf.rgf_core/class/TextInlineObj.md#class-TextInlineObj)|文本内联对象|
|[TextLayout](./api/rgf.rgf_core/class/TextLayout.md#class-TextLayout)|文本布局|


### 接口

|  名称   | 描述  |
|  ----  | ----  |
|[ICreater](./api/rgf.rgf_core/interface/ICreater.md#interface-ICreater)|设备相关资源创建者接口|
|[IDraw](./api/rgf.rgf_core/interface/IDraw.md#interface-IDraw)|绘制方法接口|
|[IEvent](./api/rgf.rgf_core/interface/IEvent.md#interface-IEvent)|事件分发接口|
|[IObjLink](./api/rgf.rgf_core/interface/IObjLink.md#interface-IObjLink)|对象接口|
|[IWinMethod](./api/rgf.rgf_core/interface/IWinMethod.md#interface-IWinMethod)|窗口常用方法接口|

### 工具

|  名称   | 描述  |
|  ----  | ----  |
|[ColorUtils](./api/rgf.rgf_utils/class/ColorUtils.md#class-ColorUtils)|色彩工具类|
|[RTimer](./api/rgf.rgf_utils/class/RTimer.md#class-RTimer)|RGF定时器|
|[RectUtils](./api/rgf.rgf_utils/class/RectUtils.md#class-RectUtils)|矩形运算工具类|
|[Tween](./api/rgf.rgf_utils/class/Tween.md#class-Tween)|缓动函数计算类|

### 其他

|  名称   | 描述  |
|  ----  | ----  |
|[Size](./api/rgf.rgf_core/class/Size.md#class-Size)|尺寸值|
|[Rect](./api/rgf.rgf_core/class/Rect.md#class-Rect)|矩形值|
|[Point](./api/rgf.rgf_core/class/Point.md#class-Point)|位置值|
|[FPoint](./api/rgf.rgf_core/class/FPoint.md#class-FPoint)|浮点位置值|
|[FRect](./api/rgf.rgf_core/class/FRect.md#class-FRect)|浮点矩形值|
|[Color](./api/rgf.rgf_core/class/Color.md#class-Color)|色彩值|
|[Matrix3X3](./api/rgf.rgf_core/class/Matrix3X3.md#class-Matrix3X3)|矩阵值|
|[ColorPct](./api/rgf.rgf_core/struct/ColorPct.md#struct-ColorPct)|颜色及百分比值|
|[Context](./api/rgf.rgf_core/struct/Context.md#struct-Context)|技术上下文|
|[WinContext](./api/rgf.rgf_core/class/WinContext.md#class-WinContext)|窗口上下文|