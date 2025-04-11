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
    /**
    *  @brief 绘制内容
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 本方法内包含 beginDraw() 和 endDraw() 方法，直接在内部进行绘制操作即可
    */
    func draw(callback:()->Unit):Bool
    /**
    *  @brief 开始绘制
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 所有绘制行为都应该在 beginDraw() 和 endDraw() 中进行
    */
    func beginDraw():Bool
    /**
    *  @brief 结束绘制
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 所有绘制行为都应该在 beginDraw() 和 endDraw() 中进行
    */
    func endDraw():Bool
    // 清除画布
    /**
    *  @brief 清除画布
    *  @param r         0.0~1.0 红
    *  @param g         0.0~1.0 绿
    *  @param b         0.0~1.0 蓝
    *  @param a         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func clear(r:Float32,g:Float32,b:Float32,a:Float32):Bool
    /**
    *  @brief 清除画布
    *  @param rgba      色彩值
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func clear(rgba:RgfFColor):Bool



    /**
    *  @brief 绘制直线
    *  @param x1            坐标x
    *  @param y1            坐标y
    *  @param x2            坐标x
    *  @param y2            坐标y
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制直线
    *  @param pos1          浮点坐标1
    *  @param pos2          浮点坐标2
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawLine (pos1:RgfFPoint, pos2:RgfFPoint, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制直线
    *  @param pos1          坐标1
    *  @param pos2          坐标2
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawLine (pos1:RgfPoint, pos2:RgfPoint, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    
    
    
    /**
    *  @brief 绘制矩形
    *  @param rect          浮点矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRectangle (rect:RgfFRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制矩形
    *  @param rect          矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRectangle (rect:RgfRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    
    
    
    /**
    *  @brief 绘制椭圆
    *  @param rect          浮点矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipse (rect:RgfFRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param rect          矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipse (rect:RgfRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param point         浮点坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipseRadius (point:RgfFPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param point         坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipseRadius (point:RgfPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    
    
    /**
    *  @brief 绘制圆角矩形
    *  @param rect          浮点矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRoundedRectangle (rect:RgfFRect, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制圆角矩形
    *  @param rect          矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRoundedRectangle (rect:RgfRect, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制圆角矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;
    
    
    
    /**
    *  @brief 绘制路径
    *  @param path          路径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawPath (path:Path, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle>):Bool;



    /**
    *  @brief 填充矩形
    *  @param rect          浮点矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRectangle (rect:RgfFRect, pBrush:Brush):Bool;
    /**
    *  @brief 填充矩形
    *  @param rect          矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRectangle (rect:RgfRect, pBrush:Brush):Bool;
    /**
    *  @brief 填充矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush):Bool;
    
    
    
    /**
    *  @brief 填充椭圆
    *  @param rect          浮点矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipse (rect:RgfFRect, pBrush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param rect          矩形
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipse (rect:RgfRect, pBrush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param point         浮点坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipseRadius (point:RgfFPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param point         坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipseRadius (point:RgfPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    
    
    /**
    *  @brief 填充圆角矩形
    *  @param rect          浮点矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRoundedRectangle (rect:RgfFRect, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    /**
    *  @brief 填充圆角矩形
    *  @param rect          矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRoundedRectangle (rect:RgfRect, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    /**
    *  @brief 填充圆角矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool;
    
    
    
    /**
    *  @brief 填充路径
    *  @param path          路径
    *  @param pBrush        画刷
    *  @param pStrokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillPath (path:Path, pBrush:Brush):Bool;
    
    

    /**
    *  @brief 绘制图层
    *  @param destRect  目标浮点矩形
    *  @param pLayer    图层
    *  @param srcRect   源浮点矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (destRect:RgfFRect, pLayer:Layer, srcRect:RgfFRect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param destRect  目标矩形
    *  @param pLayer    图层
    *  @param srcRect   源矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (destRect:RgfRect, pLayer:Layer, srcRect:RgfRect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param destX         目标左边
    *  @param destY         目标顶边
    *  @param destWidth     目标宽度
    *  @param destHeight    目标高度
    *  @param pLayer        图层
    *  @param srcX          源左边
    *  @param srcY          源顶边
    *  @param srcWidth      源宽度
    *  @param srcHeight     源高度
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, pLayer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param rectDestSrc   目标源浮点矩形
    *  @param pLayer        图层
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (rectDestSrc:RgfFRect, pLayer:Layer, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param rectDestSrc   目标源矩形
    *  @param pLayer        图层
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (rectDestSrc:RgfRect, pLayer:Layer, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param xDestSrc          目标源左边
    *  @param yDestSrc          目标源顶边
    *  @param widthDestSrc      目标源宽度
    *  @param HeightDestSrc     目标源高度
    *  @param pLayer            图层
    *  @param alpha             0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, pLayer:Layer, alpha!:Float32):Bool;
    
    
    
    /**
    *  @brief 蒙版绘图
    *  @param destRect  目标浮点矩形
    *  @param mask      蒙版
    *  @param brush     画刷
    *  @param destRect  源浮点矩形
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (destRect:RgfFRect, mask:Image, brush:Brush, srcRect:RgfFRect):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param destRect  目标矩形
    *  @param mask      蒙版
    *  @param brush     画刷
    *  @param destRect  源矩形
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (destRect:RgfRect, mask:Image, brush:Brush, srcRect:RgfRect):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param destX         目标左边
    *  @param destY         目标顶边
    *  @param destWidth     目标宽度
    *  @param destHeight    目标高度
    *  @param mask          蒙版
    *  @param brush         画刷
    *  @param srcX          源左边
    *  @param srcY          源顶边
    *  @param srcWidth      源宽度
    *  @param srcHeight     源高度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, mask:Image, brush:Brush, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param rectDestSrc   目标源浮点矩形
    *  @param mask          蒙版
    *  @param brush         画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (rectDestSrc:RgfFRect, mask:Image, brush:Brush):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param rectDestSrc   目标源矩形
    *  @param mask          蒙版
    *  @param brush         画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (rectDestSrc:RgfRect, mask:Image, brush:Brush):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param destX         目标源左边
    *  @param destY         目标源顶边
    *  @param destWidth     目标源宽度
    *  @param destHeight    目标源高度
    *  @param mask          蒙版
    *  @param brush         画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, mask:Image, brush:Brush):Bool;
    
    
    
    /**
    *  @brief 绘制位图
    *  @param destRect  目标浮点矩形
    *  @param bitmap    位图
    *  @param srcRect   源浮点矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (destRect:RgfFRect, bitmap:Bitmap, srcRect:RgfFRect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param destRect  目标矩形
    *  @param bitmap    位图
    *  @param srcRect   源矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (destRect:RgfRect, bitmap:Bitmap, srcRect:RgfRect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param destX         目标左边
    *  @param destY         目标顶边
    *  @param destWidth     目标宽度
    *  @param destHeight    目标高度
    *  @param bitmap        位图
    *  @param srcX          源左边
    *  @param srcY          源顶边
    *  @param srcWidth      源宽度
    *  @param srcHeight     源高度
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, bitmap:Bitmap, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param rectDestSrc   目标源浮点矩形
    *  @param bitmap        位图
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (rectDestSrc:RgfFRect, bitmap:Bitmap, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param rectDestSrc   目标源矩形
    *  @param bitmap        位图
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (rectDestSrc:RgfRect, bitmap:Bitmap, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param xDestSrc          目标源左边
    *  @param yDestSrc          目标源顶边
    *  @param widthDestSrc      目标源宽度
    *  @param HeightDestSrc     目标源高度
    *  @param bitmap            位图
    *  @param alpha             0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, bitmap:Bitmap, alpha!:Float32):Bool;

    
    
    /**
    *  @brief 绘制文本
    *  @param pTcore    文本核心
    *  @param pBrush    画刷
    *  @param pDwTxtLy  文本布局
    *  @param originX   横向偏移
    *  @param originY   纵向偏移
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawTexts(pTcore:TextCore,pBrush:Brush,pDwTxtLy:TextLayout,originX!:Float32,originY!:Float32):Bool;
    
    
    
    /**
    *  @brief 设置矩阵
    *  @param transform 矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func setTransform(transform:Matrix):Unit;
    /**
    *  @brief 获取矩阵
    *  @param transform 矩阵引用
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func getTransform(transform:Matrix):Unit;
    
    
    
    /**
    *  @brief 设置抗锯齿
    *  @param antialias 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func setAntialiasMode(antialias:RgfAntialiasMode):Unit;
    /**
    *  @brief 获取抗锯齿
    *  @return 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func getAntialiasMode():RgfAntialiasMode;
}