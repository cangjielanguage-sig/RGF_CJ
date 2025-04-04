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

public class RgfSize <: ToString{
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
    internal func toStruct():tagSIZE{
        return tagSIZE(width,height)
    }
    internal static func toClass(val:tagSIZE):RgfSize{
        return RgfSize(val.cx,val.cy)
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
public class RgfRect <: ToString{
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
    internal func toStruct():tagRECT{
        return tagRECT(left,top,right,bottom)
    }
    internal static func toClass(val:tagRECT):RgfRect{
        return RgfRect(val.left,val.top,val.right,val.bottom)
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
public class RgfPoint <: ToString{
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
    func toStruct():tagPOINT{
        return tagPOINT(x,y)
    }
    internal static func toClass(val:tagPOINT):RgfPoint{
        return RgfPoint(val.x,val.y)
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
internal struct RgfRectF {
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
    internal func toClass():RgfFRect{
        return RgfFRect(left,top,right,bottom)
    }
}
public class RgfFRect <: ToString{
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
    internal func toStruct():RgfRectF{
        return RgfRectF(left,top,right,bottom)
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
internal struct RgfColorF {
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
    internal func toClass():RgfFColor{
        return RgfFColor(r,g,b,a)
    }
}
public class RgfFColor <: ToString{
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
    internal func toStruct():RgfColorF{
        return RgfColorF(r,g,b,a)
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
internal struct RgfPointF {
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
    internal func toClass():RgfFPoint{
        return RgfFPoint(x,y)
    }
}
public class RgfFPoint <: ToString{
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
    internal func toStruct():RgfPointF{
        return RgfPointF(x,y)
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
internal struct RgfMatrix3X3 {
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
    internal func toClass():Rgf3X3Matrix{
        return Rgf3X3Matrix(m11,m12,m21,m22,m31,m32)
    }
};
public class Rgf3X3Matrix <: ToString{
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
    internal func toStruct():RgfMatrix3X3{
        return RgfMatrix3X3(m11,m12,m21,m22,m31,m32)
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

public struct RgfPctColor <: ToString{
    public let color:RgfFColor
    public let percentage:Float32
    const public init(color:RgfFColor,percentage:Float32) { 
        this.color = color
        this.percentage = percentage
    }
    const public init(r:Float32 , g:Float32, b:Float32, a:Float32, percentage:Float32) { 
        this.color = RgfFColor(r,g,b,a)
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

public struct RgfContext {
    internal let ctxtPtr:RgfContextPtr
    internal let hInst:HINSTANCE
    internal init(ptr:RgfContextPtr,inst:HINSTANCE) { 
        this.ctxtPtr = ptr
        this.hInst = inst
    }
}

public class RgfWinContext {
    internal var winClassCTxtPtr:RgfWinCtxt
    public init() { 
        winClassCTxtPtr = RgfWinCtxt()
    }
}