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
*  @brief 尺寸值
*/
public class Size <: ToString{
    public let width:LONG;
    public let height:LONG;
    const public init() { 
        width = 0
        height = 0
    }
    const public init(w:LONG,h:LONG) { 
        width = w
        height = h
    }
    public init(rect:Rect){
        width = rect.left - rect.right
        height = rect.bottom - rect.top
    }
    public init(rect:FRect){
        width = Int32(rect.left - rect.right)
        height = Int32(rect.bottom - rect.top)
    }
    protected func toStruct():tagSIZE{
        return tagSIZE(width,height)
    }
    protected static func toClass(val:tagSIZE):Size{
        return Size(val.cx,val.cy)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"size\":{\"w\":");
        builder.append(width);
        builder.append(",\"h\":");
        builder.append(height);
        builder.append("}");
        return builder.toString()
    }
}
/**
*  @brief 矩形值
*/
public class Rect <: ToString{
    public let left:LONG;
    public let top:LONG;
    public let right:LONG;
    public let bottom:LONG;
    const public init() { 
        left = 0
        top = 0
        right = 0
        bottom = 0
    }
    const public init(l:LONG,t:LONG,r:LONG,b:LONG) {
        left = l
        top = t
        right = r
        bottom = b
    }
    public init(rect:FRect){
        left = Int32(rect.left)
        top = Int32(rect.top)
        right = Int32(rect.right)
        bottom = Int32(rect.bottom)
    }
    protected func toStruct():tagRECT{
        return tagRECT(left,top,right,bottom)
    }
    protected static func toClass(val:tagRECT):Rect{
        return Rect(val.left,val.top,val.right,val.bottom)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"rect\":{\"l\":");
        builder.append(left);
        builder.append(",\"t\":");
        builder.append(top);
        builder.append(",\"r\":");
        builder.append(right);
        builder.append(",\"b\":");
        builder.append(bottom);
        builder.append("}");
        return builder.toString()
    }
}
/**
*  @brief 位置值
*/
public class Point <: ToString{
    public let x:LONG;
    public let y:LONG;
    const public init() { 
        x = 0
        y = 0
    }
    const public init(x:LONG,y:LONG) {
        this.x = x
        this.y = y
    }
    public init(point:FPoint){
        x = Int32(point.x)
        y = Int32(point.y)
    }
    protected func toStruct():tagPOINT{
        return tagPOINT(x,y)
    }
    protected static func toClass(val:tagPOINT):Point{
        return Point(val.x,val.y)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"pos\":{\"x\":");
        builder.append(x);
        builder.append(",\"y\":");
        builder.append(y);
        builder.append("}");
        return builder.toString()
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
public class FRect <: ToString{
    public let left:Float32;
    public let top:Float32;
    public let right:Float32;
    public let bottom:Float32;
    const public init() { 
        left = 0.0
        top = 0.0
        right = 0.0
        bottom = 0.0
    }
    const public init(l:Float32,t:Float32,r:Float32,b:Float32) {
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
    protected func toStruct():RectF{
        return RectF(left,top,right,bottom)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"rect\":{\"l\":");
        builder.append(left);
        builder.append(",\"t\":");
        builder.append(top);
        builder.append(",\"r\":");
        builder.append(right);
        builder.append(",\"b\":");
        builder.append(bottom);
        builder.append("}");
        return builder.toString()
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
public class FPoint <: ToString{
    public let x:Float32;
    public let y:Float32;
    const public init() { 
        x = 0.0
        y = 0.0
    }
    const public init(x:Float32,y:Float32) {
        this.x = x
        this.y = y
    }
    public init(point:Point){
        x = Float32(point.x)
        y = Float32(point.y)
    }
    protected func toStruct():PointF{
        return PointF(x,y)
    }
    public override func toString():String{
        let builder:StringBuilder = StringBuilder();
        builder.append("\"pos\":{\"x\":");
        builder.append(x);
        builder.append(",\"y\":");
        builder.append(y);
        builder.append("}");
        return builder.toString()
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