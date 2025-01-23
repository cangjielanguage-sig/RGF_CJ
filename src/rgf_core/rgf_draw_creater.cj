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

public interface IDrawCreater{
    // 创建纯色画刷
    func createSolidColorBrush(r:Float32 , g:Float32, b:Float32, a:Float32, width:Float32):SolidColorBrush
    func createSolidColorBrush(color:RgfFColor, width:Float32):SolidColorBrush
    //     引用式创建(本方式创建会自动释放原对象，修改对象指向)
    func createSolidColorBrush(ref:SolidColorBrush,r:Float32 , g:Float32, b:Float32, a:Float32, width:Float32):Unit
    func createSolidColorBrush(ref:SolidColorBrush,color:RgfFColor, width:Float32):Unit
    // 创建线性渐变画刷
    func createLinearGradientBrush (
        startColor:RgfFColor, 
        endColor:RgfFColor, 
        startPoint:RgfFPoint, 
        endPoint:RgfFPoint,
        midPctColor!:Array<RgfPctColor>,
        useGammaCorrection!:Bool
    ):LinearGradientBrush
    func createLinearGradientBrush (
        ref:LinearGradientBrush,
        startColor:RgfFColor, 
        endColor:RgfFColor, 
        startPoint:RgfFPoint, 
        endPoint:RgfFPoint,
        midPctColor!:Array<RgfPctColor>,
        useGammaCorrection!:Bool
    ):Unit
    // 创建位图画刷
    func createBitmapBrush (img:Image):BitmapBrush
    func createBitmapBrush (ref:BitmapBrush,img:Image):Unit
    // 创建线段风格
    func createStrokeStyle(
        startCap!:RgfCapStyle,
        endCap!:RgfCapStyle,
        dashCap!:RgfCapStyle,
        lineJoin!:RgfLineJoin,
        miterLimit!:Float32,
        dashStyle!:RgfDashStyle,
        dashOffset!:Float32,
        dashes!:Array<Float32>
    ):StrokeStyle
    func createStrokeStyle(
        ref:StrokeStyle,
        startCap!:RgfCapStyle,
        endCap!:RgfCapStyle,
        dashCap!:RgfCapStyle,
        lineJoin!:RgfLineJoin,
        miterLimit!:Float32,
        dashStyle!:RgfDashStyle,
        dashOffset!:Float32,
        dashes!:Array<Float32>
    ):Unit
    // 创建位图
    func createBitmap(width:Int32, height:Int32):Bitmap
    func createBitmap(size:RgfSize):Bitmap
    func createBitmap(ref:Bitmap,width:Int32, height:Int32):Unit
    func createBitmap(ref:Bitmap,size:RgfSize):Unit
    // 创建位图(从文件)
    func createBitmapFromFile(uri:String):Bitmap
    func createBitmapFromFile(ref:Bitmap,uri:String):Unit
    // 创建位图(从内存位图)
    func createBitmapFromMemory (pMemBmp:MemBitmap):Bitmap
    func createBitmapFromMemory (ref:Bitmap,pMemBmp:MemBitmap):Unit
    // 创建路径
    func createPath():Path
    func createPath(ref:Path):Unit
    // 创建变换矩阵
    func createMatrix (m11!:Float32, m12!:Float32, m21!:Float32, m22!:Float32, dx!:Float32, dy!:Float32):Matrix
    func createMatrix (ref:Matrix,m11!:Float32, m12!:Float32, m21!:Float32, m22!:Float32, dx!:Float32, dy!:Float32):Unit
    // 创建图层
    func createLayer (width:Int32, height:Int32):Layer
    func createLayer (size:RgfSize):Layer
    func createLayer (ref:Layer,width:Int32, height:Int32):Unit
    func createLayer (ref:Layer,size:RgfSize):Unit
    // 重置图层尺寸
    func resetLayerSize (layer:Layer,width:Int32, height:Int32, copyBitmap!:Bool):Bool
    func resetLayerSize (layer:Layer,size:RgfSize, copyBitmap!:Bool):Bool
    // 创建文本核心
    func createTextCore(gamma!:Float32,enhancedContrast!:Float32,clearTypeLevel!:Float32,renderingMode!:RgfTxtRenderingMode):TextCore
    func createTextCore(ref:TextCore,gamma!:Float32,enhancedContrast!:Float32,clearTypeLevel!:Float32,renderingMode!:RgfTxtRenderingMode):Unit
    // 创建文本行内对象
    func createTextInlineObject(x:Float32,y:Float32,width:Float32,height:Float32,img:Image):TextInlineObj
    func createTextInlineObject(rect:RgfFRect, img:Image):TextInlineObj
    func createTextInlineObject(rect:RgfRect, img:Image):TextInlineObj
    func createTextInlineObject(ref:TextInlineObj,x:Float32,y:Float32,width:Float32,height:Float32,img:Image):Unit
    func createTextInlineObject(ref:TextInlineObj,rect:RgfFRect, img:Image):Unit
    func createTextInlineObject(ref:TextInlineObj,rect:RgfRect, img:Image):Unit
    // 创建文本格式
    func createTextFormat(size:Float32,familyName!:String,locale!:String,weight!:RgfTxtFontWeight,style!:RgfTxtFontStyle,stretch!:RgfTxtFontStretch):TextFormat;
    func createTextFormat(ref:TextFormat,size:Float32,familyName!:String,locale!:String,weight!:RgfTxtFontWeight,style!:RgfTxtFontStyle,stretch!:RgfTxtFontStretch):Unit;
    // 创建文本布局
    func createTextLayout(string:String,format:TextFormat,maxWidth:Float32,maxHeight:Float32):TextLayout;
    func createTextLayout(string:String,format:TextFormat,maxSize:RgfSize):TextLayout;
    func createTextLayout(ref:TextLayout,string:String,format:TextFormat,maxWidth:Float32,maxHeight:Float32):Unit;
    func createTextLayout(ref:TextLayout,string:String,format:TextFormat,maxSize:RgfSize):Unit;
}