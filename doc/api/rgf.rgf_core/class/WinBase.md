# 类

<h2 id="class-winbase">class WinBase</h2>

基础窗口类
- 代码

```cj
public open class WinBase <: WinCore & IWinMethod
```
<h3 id="func-getnextfocus">func getNextFocus()</h3>

获取应该持有焦点的下一个窗口句柄
- 返回

|描述|
|---|
|窗口句柄|
- 代码

```cj
public func getNextFocus(): Option < RgfHwnd >
```
<h3 id="func-mousehoveruint32">func mouseHover(UInt32)</h3>

设置监听鼠标悬停
- 参数

|名称|类型|描述|
|---|---|---|
|hoverTime|UInt32|悬停触发时间|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func mouseHover(hoverTime: UInt32): Bool
```
<h3 id="func-mouseleavebool">func mouseLeave(Bool)</h3>

设置监听鼠标离开
- 参数

|名称|类型|描述|
|---|---|---|
|use|Bool|是否监听|
- 返回

|描述|
|---|
|是否成功|
- 代码

```cj
public func mouseLeave(use: Bool): Bool
```
<h3 id="func-showbool">func show(Bool)</h3>

设置窗口是否显示
- 参数

|名称|类型|描述|
|---|---|---|
|show|Bool|是否显示|
- 代码

```cj
public func show(show: Bool): Unit
```
