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

public interface IDrawContent{
    // 开始绘制
    func beginDraw():Bool
    // 结束绘制
    func endDraw():Bool
    // 清除画布
    func clear(r:Float32,g:Float32,b:Float32,a:Float32):Bool
    func clear(rgba:RgfFColor):Bool

    // 绘制直线
    func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawLine (pos1:RgfFPoint, pos2:RgfFPoint, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawLine (pos1:RgfPoint, pos2:RgfPoint, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    // 绘制矩形
    func drawRectangle (rect:RgfFRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawRectangle (rect:RgfRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    // 绘制椭圆
    func drawEllipse (rect:RgfFRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawEllipse (rect:RgfRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    // 绘制椭圆
    func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    // 绘制圆角矩形
    func drawRoundedRectangle (rect:RgfFRect, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawRoundedRectangle (rect:RgfRect, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    // 绘制路径
    func drawPath (path:Path, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    // 填充矩形
    func fillRectangle (rect:RgfFRect, pBrush:Brush):Bool;
    func fillRectangle (rect:RgfRect, pBrush:Brush):Bool;
    func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush):Bool;
    // 填充椭圆
    func fillEllipse (rect:RgfFRect, pBrush:Brush):Bool;
    func fillEllipse (rect:RgfRect, pBrush:Brush):Bool;
    func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush):Bool;
    // 填充椭圆
    func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    // 填充圆角矩形
    func fillRoundedRectangle (rect:RgfFRect, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    func fillRoundedRectangle (rect:RgfRect, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    // 填充路径
    func fillPath (path:Path, pBrush:Brush):Bool;
    // 绘制图层
    func pushLayer (destRect:RgfFRect, pLayer:Layer, srcRect:RgfFRect, alpha!:Float32):Bool;
    func pushLayer (destRect:RgfRect, pLayer:Layer, srcRect:RgfRect, alpha!:Float32):Bool;
    func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, pLayer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32):Bool;
    func pushLayer (rectDestSrc:RgfFRect, pLayer:Layer, alpha!:Float32):Bool;
    func pushLayer (rectDestSrc:RgfRect, pLayer:Layer, alpha!:Float32):Bool;
    func pushLayer (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, pLayer:Layer, alpha!:Float32):Bool;
    // 蒙版绘图
    func fillOpacityMask (destRect:RgfFRect, mask:Image, brush:Brush, srcRect:RgfFRect):Bool;
    func fillOpacityMask (destRect:RgfRect, mask:Image, brush:Brush, srcRect:RgfRect):Bool;
    func fillOpacityMask (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, mask:Image, brush:Brush, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32):Bool;
    func fillOpacityMask (rectDestSrc:RgfFRect, mask:Image, brush:Brush):Bool;
    func fillOpacityMask (rectDestSrc:RgfRect, mask:Image, brush:Brush):Bool;
    func fillOpacityMask (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, mask:Image, brush:Brush):Bool;
    // 绘制位图
    func drawBitmap (destRect:RgfFRect, bitmap:Bitmap, srcRect:RgfFRect, alpha!:Float32):Bool;
    func drawBitmap (destRect:RgfRect, bitmap:Bitmap, srcRect:RgfRect, alpha!:Float32):Bool;
    func drawBitmap (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, bitmap:Bitmap, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32):Bool;
    func drawBitmap (rectDestSrc:RgfFRect, bitmap:Bitmap, alpha!:Float32):Bool;
    func drawBitmap (rectDestSrc:RgfRect, bitmap:Bitmap, alpha!:Float32):Bool;
    func drawBitmap (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, bitmap:Bitmap, alpha!:Float32):Bool;
    // 绘制文本
    func drawTexts(pTcore:TextCore,pBrush:Brush,pDwTxtLy:TextLayout,originX!:Float32,originY!:Float32):Bool;
    // 设置矩阵
    func setTransform(transform:Matrix):Unit;
    // 获取矩阵
    func getTransform(transform:Matrix):Unit;
    // 设置抗锯齿
    func setAntialiasMode(antialias:RgfAntialiasMode):Unit;
    // 获取抗锯齿
    func getAntialiasMode():RgfAntialiasMode;
}