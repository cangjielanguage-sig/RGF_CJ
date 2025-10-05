/**
 * Copyright 2025 RaoZiJun
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package rgf.rgf_core
import rgf.win_def.*

/**
*  @brief 尺寸接口
*/
public interface ISize<T> {
    prop width:T;
    prop height:T;
}
/**
*  @brief 点位接口
*/
public interface IPoint<T> {
    prop x:T;
    prop y:T;
}
/**
*  @brief 矩形接口
*/
public interface IRect<T> <: ISize<T> {
    prop left:T;
    prop top:T;
    prop right:T;
    prop bottom:T;
}

/**
*  @brief 尺寸值
*/
public class Size <: ISize<LONG> & ToString{
    public let _width:LONG;
    public let _height:LONG;
    public prop width:LONG{ get(){ _width } }
    public prop height:LONG{ get(){ _height } }
    const public init() { 
        _width = 0
        _height = 0
    }
    const public init(w:LONG,h:LONG) { 
        _width = w
        _height = h
    }
    public init(rect:Rect){
        _width = rect.left - rect.right
        _height = rect.bottom - rect.top
    }
    public init(rect:FRect){
        _width = Int32(rect.left - rect.right)
        _height = Int32(rect.bottom - rect.top)
    }
    protected func toStruct():tagSIZE{
        return tagSIZE(_width,_height)
    }
    protected static func toClass(val:tagSIZE):Size{
        return Size(val.cx,val.cy)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"size\":{\"w\":");
        builder.append(_width);
        builder.append(",\"h\":");
        builder.append(_height);
        builder.append("}");
        return builder.toString()
    }
}
public class FSize <: ISize<Float32> & ToString{
    public let _width:Float32;
    public let _height:Float32;
    public prop width:Float32{ get(){ _width } }
    public prop height:Float32{ get(){ _height } }
    const public init() { 
        _width = 0.0
        _height = 0.0
    }
    const public init(w:Float32,h:Float32) { 
        _width = w
        _height = h
    }
    public init(rect:Rect){
        _width = Float32(rect.left - rect.right)
        _height = Float32(rect.bottom - rect.top)
    }
    public init(rect:FRect){
        _width = rect.left - rect.right
        _height = rect.bottom - rect.top
    }
    protected func toSize():tagSIZE{
        return tagSIZE(Int32(_width),Int32(_height))
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"size\":{\"w\":");
        builder.append(_width);
        builder.append(",\"h\":");
        builder.append(_height);
        builder.append("}");
        return builder.toString()
    }
}
/**
*  @brief 矩形值
*/
public class Rect <: IRect<LONG> & ToString{
    internal let _left:LONG;
    public prop left:LONG{ get(){ _left } }
    internal let _top:LONG;
    public prop top:LONG{ get(){ _top } }
    internal let  _right:LONG;
    public prop right:LONG{ get(){ _right } }
    internal let _bottom:LONG;
    public prop bottom:LONG{ get(){ _bottom } }

    public prop size:Size{ get(){ Size(_right-_left,_bottom-_top) } }
    public prop point:Point{ get(){ Point(_left,_top) } }
    public prop width:LONG{ get(){ _right-_left } }
    public prop height:LONG{ get(){ _bottom-_top } }
    const public init() { 
        _left = 0
        _top = 0
        _right = 0
        _bottom = 0
    }
    const public init(l:LONG,t:LONG,r:LONG,b:LONG) {
        _left = l
        _top = t
        _right = r
        _bottom = b
    }
    const public init(pos:Point,radius:LONG) {
        _left = pos._x - radius
        _top = pos._y - radius
        _right = pos._x + radius
        _bottom = pos._y + radius
    }
    const public init(pos:Point,width:LONG,height:LONG) {
        _left = pos._x
        _top = pos._y
        _right = pos._x + width
        _bottom = pos._y + height
    }
    const public init(pos:Point,size:Size) {
        _left = pos._x
        _top = pos._y
        _right = pos._x + size._width
        _bottom = pos._y + size._height
    }
    const public init(pos1:Point,pos2:Point) {
        if(pos1._x <= pos2._x){
            _left = pos1._x
            _right = pos2._x
        }else{
            _left = pos2._x
            _right = pos1._x
        }
        if(pos1._y <= pos2._y){
            _top = pos1._y
            _bottom = pos2._y
        }else{
            _top = pos2._y
            _bottom = pos1._y
        }
    }
    public init(rect:FRect){
        _left = Int32(rect._left)
        _top = Int32(rect._top)
        _right = Int32(rect._right)
        _bottom = Int32(rect._bottom)
    }
    public init(rect:FRect,border:Float32){
        _left = Int32(rect._left - border)
        _top = Int32(rect._top - border)
        _right = Int32(rect._right + border)
        _bottom = Int32(rect._bottom + border)
    }
    const public init(rect:Rect){
        _left = rect._left
        _top = rect._top
        _right = rect._right
        _bottom = rect._bottom
    }
    const public init(rect:Rect,border:Int32){
        _left = rect._left - border
        _top = rect._top - border
        _right = rect._right + border
        _bottom = rect._bottom + border
    }
    protected func toStruct():tagRECT{
        return tagRECT(_left,_top,_right,_bottom)
    }
    protected static func toClass(val:tagRECT):Rect{
        return Rect(val.left,val.top,val.right,val.bottom)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"rect\":{\"l\":");
        builder.append(_left);
        builder.append(",\"t\":");
        builder.append(_top);
        builder.append(",\"r\":");
        builder.append(_right);
        builder.append(",\"b\":");
        builder.append(_bottom);
        builder.append("}");
        return builder.toString()
    }
    const public operator func +(right:Point):Rect{
        return Rect(
            this._left + right._x,
            this._top + right._y,
            this._right + right._x,
            this._bottom + right._y
        )
    }
    const public operator func -(right:Point):Rect{
        return Rect(
            this._left - right._x,
            this._top - right._y,
            this._right - right._x,
            this._bottom - right._y
        )
    }
}
/**
*  @brief 位置值
*/
public class Point <: IPoint<LONG> & ToString{
    internal let _x:LONG;
    public prop x:LONG{ get(){ _x } }
    internal let _y:LONG;
    public prop y:LONG{ get(){ _y } }
    const public init() { 
        _x = 0
        _y = 0
    }
    const public init(x:LONG,y:LONG) {
        this._x = x
        this._y = y
    }
    public init(point:FPoint){
        _x = Int32(point.x)
        _y = Int32(point.y)
    }
    protected func toStruct():tagPOINT{
        return tagPOINT(_x,_y)
    }
    protected static func toClass(val:tagPOINT):Point{
        return Point(val.x,val.y)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"pos\":{\"x\":");
        builder.append(_x);
        builder.append(",\"y\":");
        builder.append(_y);
        builder.append("}");
        return builder.toString()
    }
    const public operator func +(right:Point):Point{
        return Point(
            this._x + right._x,
            this._y + right._y
        )
    }
    const public operator func -(right:Point):Point{
        return Point(
            this._x - right._x,
            this._y - right._y
        )
    }
}

@C
protected struct RectF {
    public var left:Float32;
    public var top:Float32;
    public var right:Float32;
    public var bottom:Float32;
    public init() { 
        left = 0.0
        top = 0.0
        right = 0.0
        bottom = 0.0
    }
    public init(l:Float32,t:Float32,r:Float32,b:Float32) {
        left = l
        top = t
        right = r
        bottom = b
    }
    public init(rect:Rect){
        left = Float32(rect.left)
        top = Float32(rect.top)
        right = Float32(rect.right)
        bottom = Float32(rect.bottom)
    }
    internal func toClass():FRect{
        return FRect(left,top,right,bottom)
    }
}
/**
*  @brief 浮点矩形值
*/
public class FRect <: IRect<Float32> & ToString{
    internal let _left:Float32;
    public prop left:Float32{ get(){ _left } }
    internal let _top:Float32;
    public prop top:Float32{ get(){ _top } }
    internal let _right:Float32;
    public prop right:Float32{ get(){ _right } }
    internal let _bottom:Float32;
    public prop bottom:Float32{ get(){ _bottom } }

    public prop size:FSize{ get(){ FSize(_right-_left,_bottom-_top) } }
    public prop point:FPoint{ get(){ FPoint(_left,_top) } }
    public prop width:Float32{ get(){ _right-_left } }
    public prop height:Float32{ get(){ _bottom-_top } }
    const public init() { 
        _left = 0.0
        _top = 0.0
        _right = 0.0
        _bottom = 0.0
    }
    const public init(l:Float32,t:Float32,r:Float32,b:Float32) {
        _left = l
        _top = t
        _right = r
        _bottom = b
    }
    const public init(pos:FPoint,radius:Float32) {
        _left = pos._x - radius
        _top = pos._y - radius
        _right = pos._x + radius
        _bottom = pos._y + radius
    }
    const public init(pos:FPoint,width:Float32,height:Float32) {
        _left = pos._x
        _top = pos._y
        _right = pos._x + width
        _bottom = pos._y + height
    }
    const public init(pos:FPoint,size:FSize) {
        _left = pos._x
        _top = pos._y
        _right = pos._x + size._width
        _bottom = pos._y + size._height
    }
    const public init(pos1:FPoint,pos2:FPoint) {
        if(pos1._x <= pos2._x){
            _left = pos1._x
            _right = pos2._x
        }else{
            _left = pos2._x
            _right = pos1._x
        }
        if(pos1._y <= pos2._y){
            _top = pos1._y
            _bottom = pos2._y
        }else{
            _top = pos2._y
            _bottom = pos1._y
        }
    }
    public init(rect:Rect){
        _left = Float32(rect._left)
        _top = Float32(rect._top)
        _right = Float32(rect._right)
        _bottom = Float32(rect._bottom)
    }
    public init(rect:Rect,border:Int32){
        _left = Float32(rect._left - border)
        _top = Float32(rect._top - border)
        _right = Float32(rect._right + border) 
        _bottom = Float32(rect._bottom + border)
    }
    const public init(rect:FRect){
        _left = rect._left
        _top = rect._top
        _right = rect._right
        _bottom = rect._bottom
    }
    const public init(rect:FRect,border:Float32){
        _left = rect._left - border
        _top = rect._top - border
        _right = rect._right + border
        _bottom = rect._bottom + border
    }
    protected func toStruct():RectF{
        return RectF(_left,_top,_right,_bottom)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"rect\":{\"l\":");
        builder.append(_left);
        builder.append(",\"t\":");
        builder.append(_top);
        builder.append(",\"r\":");
        builder.append(_right);
        builder.append(",\"b\":");
        builder.append(_bottom);
        builder.append("}");
        return builder.toString()
    }
    const public operator func +(right:FPoint):FRect{
        return FRect(
            this._left + right._x,
            this._top + right._y,
            this._right + right._x,
            this._bottom + right._y
        )
    }
    const public operator func -(right:FPoint):FRect{
        return FRect(
            this._left - right._x,
            this._top - right._y,
            this._right - right._x,
            this._bottom - right._y
        )
    }
}
@C
protected struct ColorF {
    public var r:Float32;
    public var g:Float32;
    public var b:Float32;
    public var a:Float32;
    public init() { 
        r = 0.0
        g = 0.0
        b = 0.0
        a = 1.0
    }
    public init(r:Float32,g:Float32,b:Float32,a:Float32) {
        this.r = r
        this.g = g
        this.b = b
        this.a = a
    }
    internal func toClass():Color{
        return Color(r,g,b,a)
    }
}
/**
*  @brief 色彩值
*/
public class Color <: ToString{
    public let r:Float32;
    public let g:Float32;
    public let b:Float32;
    public let a:Float32;
    const public init() { 
        r = 0.0
        g = 0.0
        b = 0.0
        a = 1.0
    }
    const public init(r:Float32,g:Float32,b:Float32,a:Float32) {
        this.r = r
        this.g = g
        this.b = b
        this.a = a
    }
    const public init(r:Float32,g:Float32,b:Float32) {
        this.r = r
        this.g = g
        this.b = b
        this.a = 1.0
    }
    public init(r:UInt8,g:UInt8,b:UInt8,a:UInt8) {
        this.r = Float32(r) / 255.0
        this.g = Float32(g) / 255.0
        this.b = Float32(b) / 255.0
        this.a = Float32(a) / 255.0
    }
    public init(r:UInt8,g:UInt8,b:UInt8) {
        this.r = Float32(r) / 255.0
        this.g = Float32(g) / 255.0
        this.b = Float32(b) / 255.0
        this.a = 1.0
    }
    protected func toStruct():ColorF{
        return ColorF(r,g,b,a)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"color\":{\"r\":");
        builder.append(Int8(r * 255.0));
        builder.append(",\"g\":");
        builder.append(Int8(g * 255.0));
        builder.append(",\"b\":");
        builder.append(Int8(b * 255.0));
        builder.append(",\"a\":");
        builder.append(Int8(a * 255.0));
        builder.append("}");
        return builder.toString()
    }
}
@C
protected struct PointF {
    public var x:Float32;
    public var y:Float32;
    public init() { 
        x = 0.0
        y = 0.0
    }
    public init(x:Float32,y:Float32) {
        this.x = x
        this.y = y
    }
    internal func toClass():FPoint{
        return FPoint(x,y)
    }
}
/**
*  @brief 浮点位置值
*/
public class FPoint <: IPoint<Float32> & ToString{
    internal let _x:Float32;
    public prop x:Float32{ get(){ _x } }
    internal let _y:Float32;
    public prop y:Float32{ get(){ _y } }
    const public init() { 
        _x = 0.0
        _y = 0.0
    }
    const public init(x:Float32,y:Float32) {
        this._x = x
        this._y = y
    }
    public init(point:Point){
        _x = Float32(point.x)
        _y = Float32(point.y)
    }
    protected func toStruct():PointF{
        return PointF(_x,_y)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"pos\":{\"x\":");
        builder.append(_x);
        builder.append(",\"y\":");
        builder.append(_y);
        builder.append("}");
        return builder.toString()
    }
    const public operator func +(right:FPoint):FPoint{
        return FPoint(
            this._x + right._x,
            this._y + right._y
        )
    }
    const public operator func -(right:FPoint):FPoint{
        return FPoint(
            this._x - right._x,
            this._y - right._y
        )
    }
}
@C
protected struct Matrix33 {
    public var m11:Float32;
    public var m12:Float32;
    public var m21:Float32;
    public var m22:Float32;
    public var m31:Float32;
    public var m32:Float32;
    public init() { 
        m11 = 1.0
        m12 = 0.0
        m21 = 0.0
        m22 = 1.0
        m31 = 0.0
        m32 = 0.0
    }
    public init(m11:Float32,m12:Float32,m21:Float32,m22:Float32,m31:Float32,m32:Float32) {
        this.m11 = m11
        this.m12 = m12
        this.m21 = m21
        this.m22 = m22
        this.m31 = m31
        this.m32 = m32
    }
    internal func toClass():Matrix3X3{
        return Matrix3X3(m11,m12,m21,m22,m31,m32)
    }
};
/**
*  @brief 矩阵值
*/
public class Matrix3X3 <: ToString{
    public let m11:Float32;
    public let m12:Float32;
    public let m21:Float32;
    public let m22:Float32;
    public let m31:Float32;
    public let m32:Float32;
    const public init() { 
        m11 = 1.0
        m12 = 0.0
        m21 = 0.0
        m22 = 1.0
        m31 = 0.0
        m32 = 0.0
    }
    const public init(m11:Float32,m12:Float32,m21:Float32,m22:Float32,m31:Float32,m32:Float32) {
        this.m11 = m11
        this.m12 = m12
        this.m21 = m21
        this.m22 = m22
        this.m31 = m31
        this.m32 = m32
    }
    protected func toStruct():Matrix33{
        return Matrix33(m11,m12,m21,m22,m31,m32)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"mtx\":[[");
        builder.append(m11);
        builder.append(",");
        builder.append(m12);
        builder.append("],[");
        builder.append(m21);
        builder.append(",");
        builder.append(m22);
        builder.append("],[");
        builder.append(m31);
        builder.append(",");
        builder.append(m32);
        builder.append("]]");
        return builder.toString()
    }
};
/**
*  @brief 颜色及百分比值
*/
public struct ColorPct <: ToString{
    public let color:Color
    public let percentage:Float32
    const public init(color:Color,percentage:Float32) { 
        this.color = color
        this.percentage = percentage
    }
    const public init(r:Float32 , g:Float32, b:Float32, a:Float32, percentage:Float32) { 
        this.color = Color(r,g,b,a)
        this.percentage = percentage
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"pctColor\":{\"pct\":");
        builder.append(percentage);
        builder.append(",");
        builder.append(color);
        builder.append("}");
        return builder.toString()
    }
}
/**
*  @brief 技术上下文
*/
public struct Context {
    internal let ctxtPtr:ContextPtr
    internal let hInst:HINSTANCE
    internal init(ptr:ContextPtr,inst:HINSTANCE) { 
        this.ctxtPtr = ptr
        this.hInst = inst
    }
}
/**
*  @brief 窗口上下文
*/
public class WinContext {
    internal var winClassCTxtPtr:RgfCtxt
    internal var _className:String = ""
    public init() { 
        winClassCTxtPtr = RgfCtxt()
    }
    public prop className:String{
        get(){
            return _className
        }
    }
}