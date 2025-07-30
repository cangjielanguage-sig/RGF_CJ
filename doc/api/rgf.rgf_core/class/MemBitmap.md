# 类

<h2 id="class-MemBitmap">class MemBitmap</h2>

内存位图
> 设备无关资源

- 代码

```cj
public open class MemBitmap <: SfcSubObjBase
```
<h3 id="func-init">func init()</h3>

创建空内存位图实例
- 代码

```cj
public init()
```
<h3 id="func-initString">func init(String)</h3>

从文件加载位图
- 参数

|名称|类型|描述|
|---|---|---|
|uri|String|文件路径|
- 代码

```cj
public init(uri: String)
```
<h3 id="func-loadFromFileString">func loadFromFile(String)</h3>

从文件加载位图
- 参数

|名称|类型|描述|
|---|---|---|
|uri|String|文件路径|
- 返回

|描述|
|---|
|是否加载成功|
- 代码

```cj
public func loadFromFile(uri: String): Bool
```
<h3 id="func-loadFromScreen">func loadFromScreen()</h3>

从屏幕截取图像作为位图
- 返回

|描述|
|---|
|是否加载成功|
- 代码

```cj
public func loadFromScreen(): Bool
```
<h3 id="func-saveToFileStringImgFormat">func saveToFile(String,ImgFormat)</h3>

将内存位图保存到文件中
- 参数

|名称|类型|描述|
|---|---|---|
|uri|String||
|format|ImgFormat||
- 返回

|描述|
|---|
|是否加载成功|
- 代码

```cj
public func saveToFile(uri: String, format: ImgFormat): Bool
```
<h3 id="func-traversePixelsUInt32UInt32UInt32UInt32ImgLockBoxColor-Unit">func traversePixels(UInt32,UInt32,UInt32,UInt32,ImgLock,(Box<Color>)->Unit)</h3>

根据指定模式遍历像素
- 参数

|名称|类型|描述|
|---|---|---|
|x|UInt32|左边|
|y|UInt32|顶边|
|width|UInt32|宽度|
|height|UInt32|高度|
|lockMod|ImgLock|访问模式|
|callback|(Box<Color>)->Unit|像素色彩回调函数|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func traversePixels(x: UInt32, y: UInt32, width: UInt32, height: UInt32, lockMod: ImgLock, callback:(color: Box < Color >) -> Unit): Bool
```
<h3 id="func-traversePixelsRectImgLockBoxColor-Unit">func traversePixels(Rect,ImgLock,(Box<Color>)->Unit)</h3>

根据指定模式遍历像素
- 参数

|名称|类型|描述|
|---|---|---|
|rect|Rect|矩形|
|lockMod|ImgLock|访问模式|
|callback|(Box<Color>)->Unit|像素色彩回调函数|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func traversePixels(rect: Rect, lockMod: ImgLock, callback:(color: Box < Color >) -> Unit): Bool
```
<h3 id="func-traversePixelsFRectImgLockBoxColor-Unit">func traversePixels(FRect,ImgLock,(Box<Color>)->Unit)</h3>

根据指定模式遍历像素
- 参数

|名称|类型|描述|
|---|---|---|
|rect|FRect|浮点矩形|
|lockMod|ImgLock|访问模式|
|callback|(Box<Color>)->Unit|像素色彩回调函数|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func traversePixels(rect: FRect, lockMod: ImgLock, callback:(color: Box < Color >) -> Unit): Bool
```
