# 类

<h2 id="class-cursor">class Cursor</h2>

光标管理类
- 代码

```cj
public open class Cursor
```
<h3 id="func-setcursoricon">func setCursor(Icon)</h3>

设置光标句柄
- 参数

|名称|类型|描述|
|---|---|---|
|h|Icon|新光标句柄|
- 返回

|描述|
|---|
|旧光标句柄|
- 代码

```cj
public static func setCursor(h: Icon): Option < Icon >
```
<h3 id="func-setsystemcursoriconsyscursorid">func setSystemCursor(Icon,SysCursorId)</h3>

替代系统光标
- 参数

|名称|类型|描述|
|---|---|---|
|h|Icon|新光标句柄|
|id|SysCursorId|光标标识|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public static func setSystemCursor(h: Icon, id: SysCursorId): Unit
```
<h3 id="func-showbool">func show(Bool)</h3>

光标显示状态修改
- 参数

|名称|类型|描述|
|---|---|---|
|show|Bool|是否显示|
- 返回

|描述|
|---|
|显示计数|
- 代码

```cj
public static func show(show: Bool): Int32
```
<h3 id="prop-clip-rect">prop clip: Rect</h3>

设置或获取光标裁剪空间，限制光标位置
- 代码

```cj
public static mut prop clip: Rect
```
<h3 id="prop-cursor-icon">prop cursor: Icon</h3>

获取光标句柄
- 代码

```cj
public static prop cursor: Icon
```
<h3 id="prop-pos-point">prop pos: Point</h3>

设置或获取光标位置信息
- 代码

```cj
public static mut prop pos: Point
```
