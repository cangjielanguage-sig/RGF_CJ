# 类

<h2 id="class-cursor">class Cursor</h2>

```cj
public open class Cursor
```
光标管理类
<h3 id="func-setcursoricon">func setCursor(Icon)</h3>

```cj
public static func setCursor(h: Icon): Option < Icon >
```
设置光标句柄

参数: 

|名称|类型|描述|
|---|---|---|
|h|Icon|新光标句柄|

返回: 

- 旧光标句柄

<h3 id="func-setsystemcursoriconsyscursorid">func setSystemCursor(Icon,SysCursorId)</h3>

```cj
public static func setSystemCursor(h: Icon, id: SysCursorId): Unit
```
替代系统光标

参数: 

|名称|类型|描述|
|---|---|---|
|h|Icon|新光标句柄|
|id|SysCursorId|光标标识|

返回: 

- 是否成功

<h3 id="func-showbool">func show(Bool)</h3>

```cj
public static func show(show: Bool): Int32
```
光标显示状态修改

参数: 

|名称|类型|描述|
|---|---|---|
|show|Bool|是否显示|

返回: 

- 显示计数

<h3 id="prop-clip-rect">prop clip: Rect</h3>

```cj
public static mut prop clip: Rect
```
设置或获取光标裁剪空间，限制光标位置
<h3 id="prop-cursor-icon">prop cursor: Icon</h3>

```cj
public static prop cursor: Icon
```
获取光标句柄
<h3 id="prop-pos-point">prop pos: Point</h3>

```cj
public static mut prop pos: Point
```
设置或获取光标位置信息
