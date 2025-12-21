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
/**
*  @brief 绘制方法接口
*/
public interface IDraw{
    /**
    *  @brief 绘制内容
    *  @param callback 回调函数
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 本方法内包含 beginDraw() 和 endDraw() 方法，直接在内部进行绘制操作即可
    */
    func draw(callback:()->Unit):Bool{
        if(beginDraw()){
            callback()
            endDraw()
        }else{
            false
        }
    }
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
    func clear(rgba:Color):Bool



    /**
    *  @brief 绘制直线
    *  @param x1            坐标x
    *  @param y1            坐标y
    *  @param x2            坐标x
    *  @param y2            坐标y
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制直线
    *  @param pos1          浮点坐标1
    *  @param pos2          浮点坐标2
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawLine (pos1:FPoint, pos2:FPoint, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制直线
    *  @param pos1          坐标1
    *  @param pos2          坐标2
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawLine (pos1:Point, pos2:Point, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    
    
    
    /**
    *  @brief 绘制矩形
    *  @param rect          浮点矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRectangle (rect:FRect, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制矩形
    *  @param rect          矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRectangle (rect:Rect, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    
    
    
    /**
    *  @brief 绘制椭圆
    *  @param rect          浮点矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipse (rect:FRect, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param rect          矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipse (rect:Rect, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param point         浮点坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipseRadius (point:FPoint, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制椭圆
    *  @param point         坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawEllipseRadius (point:Point, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    
    
    /**
    *  @brief 绘制圆角矩形
    *  @param rect          浮点矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRoundedRectangle (rect:FRect, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制圆角矩形
    *  @param rect          矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRoundedRectangle (rect:Rect, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    /**
    *  @brief 绘制圆角矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;
    
    
    
    /**
    *  @brief 绘制路径
    *  @param path          路径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawPath (path:Path, brush:Brush, strokeStyle!:Option<StrokeStyle>):Bool;



    /**
    *  @brief 填充矩形
    *  @param rect          浮点矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRectangle (rect:FRect, brush:Brush):Bool;
    /**
    *  @brief 填充矩形
    *  @param rect          矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRectangle (rect:Rect, brush:Brush):Bool;
    /**
    *  @brief 填充矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool;
    
    
    
    /**
    *  @brief 填充椭圆
    *  @param rect          浮点矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipse (rect:FRect, brush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param rect          矩形
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipse (rect:Rect, brush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param x             左边
    *  @param y             顶边
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param point         浮点坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipseRadius (point:FPoint, xRadius:Float32, yRadius:Float32, brush:Brush):Bool;
    /**
    *  @brief 填充椭圆
    *  @param point         坐标点
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillEllipseRadius (point:Point, xRadius:Float32, yRadius:Float32, brush:Brush):Bool;
    
    
    /**
    *  @brief 填充圆角矩形
    *  @param rect          浮点矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRoundedRectangle (rect:FRect, xRadius:Float32, yRadius:Float32, brush:Brush):Bool;
    /**
    *  @brief 填充圆角矩形
    *  @param rect          矩形
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRoundedRectangle (rect:Rect, xRadius:Float32, yRadius:Float32, brush:Brush):Bool;
    /**
    *  @brief 填充圆角矩形
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param xRadius       横向半径
    *  @param yRadius       纵向半径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool;
    

    /**
    *  @brief 填充径向渐变效果
    *  @param rect          浮点矩形
    *  @param center        中心色彩画刷
    *  @param side          外侧色彩画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRadialGradient (rect:FRect,center:Color ,side:Color):Bool;
    /**
    *  @brief 填充径向渐变效果
    *  @param rect          矩形
    *  @param center        中心色彩画刷
    *  @param side          外侧色彩画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRadialGradient (rect:Rect,center:Color ,side:Color):Bool;
    /**
    *  @brief 填充径向渐变效果
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @param center        中心色彩画刷
    *  @param side          外侧色彩画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillRadialGradient (x:Float32, y:Float32, width:Float32, height:Float32,center:Color ,side:Color):Bool;
    
    /**
    *  @brief 填充路径
    *  @param path          路径
    *  @param brush        画刷
    *  @param strokeStyle  样式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillPath (path:Path, brush:Brush):Bool;
    
    

    /**
    *  @brief 绘制图层
    *  @param destRect  目标浮点矩形
    *  @param layer    图层
    *  @param srcRect   源浮点矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (destRect:FRect, layer:Layer, srcRect:FRect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param destRect  目标矩形
    *  @param layer    图层
    *  @param srcRect   源矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (destRect:Rect, layer:Layer, srcRect:Rect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param destX         目标左边
    *  @param destY         目标顶边
    *  @param destWidth     目标宽度
    *  @param destHeight    目标高度
    *  @param layer        图层
    *  @param srcX          源左边
    *  @param srcY          源顶边
    *  @param srcWidth      源宽度
    *  @param srcHeight     源高度
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, layer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param rectDestSrc   目标源浮点矩形
    *  @param layer        图层
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (rectDestSrc:FRect, layer:Layer, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param rectDestSrc   目标源矩形
    *  @param layer        图层
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (rectDestSrc:Rect, layer:Layer, alpha!:Float32):Bool;
    /**
    *  @brief 绘制图层
    *  @param xDestSrc          目标源左边
    *  @param yDestSrc          目标源顶边
    *  @param widthDestSrc      目标源宽度
    *  @param HeightDestSrc     目标源高度
    *  @param layer            图层
    *  @param alpha             0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func pushLayer (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, layer:Layer, alpha!:Float32):Bool;
    
    
    
    /**
    *  @brief 蒙版绘图
    *  @param destRect  目标浮点矩形
    *  @param mask      蒙版
    *  @param brush     画刷
    *  @param destRect  源浮点矩形
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (destRect:FRect, mask:Image, brush:Brush, srcRect:FRect):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param destRect  目标矩形
    *  @param mask      蒙版
    *  @param brush     画刷
    *  @param destRect  源矩形
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (destRect:Rect, mask:Image, brush:Brush, srcRect:Rect):Bool;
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
    func fillOpacityMask (rectDestSrc:FRect, mask:Image, brush:Brush):Bool;
    /**
    *  @brief 蒙版绘图
    *  @param rectDestSrc   目标源矩形
    *  @param mask          蒙版
    *  @param brush         画刷
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func fillOpacityMask (rectDestSrc:Rect, mask:Image, brush:Brush):Bool;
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
    func drawBitmap (destRect:FRect, bitmap:Bitmap, srcRect:FRect, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param destRect  目标矩形
    *  @param bitmap    位图
    *  @param srcRect   源矩形
    *  @param alpha     0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (destRect:Rect, bitmap:Bitmap, srcRect:Rect, alpha!:Float32):Bool;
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
    func drawBitmap (rectDestSrc:FRect, bitmap:Bitmap, alpha!:Float32):Bool;
    /**
    *  @brief 绘制位图
    *  @param rectDestSrc   目标源矩形
    *  @param bitmap        位图
    *  @param alpha         0.0~1.0 透明度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawBitmap (rectDestSrc:Rect, bitmap:Bitmap, alpha!:Float32):Bool;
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
    func drawBitmap (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, heightDestSrc:Float32, bitmap:Bitmap, alpha!:Float32):Bool;

    
    
    /**
    *  @brief 绘制文本
    *  @param pTcore    文本核心
    *  @param brush    画刷
    *  @param dwTxtLy  文本布局
    *  @param originX   横向偏移
    *  @param originY   纵向偏移
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,originX!:Float32,originY!:Float32):Bool;
    /**
    *  @brief 绘制文本
    *  @param pTcore    文本核心
    *  @param brush    画刷
    *  @param dwTxtLy  文本布局
    *  @param origin    横纵浮点偏移量
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,origin:FPoint):Bool;
    /**
    *  @brief 绘制文本
    *  @param pTcore    文本核心
    *  @param brush    画刷
    *  @param dwTxtLy  文本布局
    *  @param origin    横纵偏移量
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,origin:Point):Bool;
    
    
    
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
    *  @brief 矩阵属性
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    mut prop transform:Matrix;
    
    
    
    /**
    *  @brief 设置抗锯齿
    *  @param antialias 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func setAntialias(antialias:Antialias):Unit;
    /**
    *  @brief 获取抗锯齿
    *  @return 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func getAntialias():Antialias;
    /**
    *  @brief 抗锯齿模式属性
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    mut prop antialias:Antialias;



    /**
    *  @brief 设置裁剪区域
    *  @param x             左边
    *  @param y             顶边
    *  @param width         宽度
    *  @param height        高度
    *  @return 是否完成设置
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func setClip (x:Float32, y:Float32, width:Float32, height:Float32):Bool;
    /**
    *  @brief 设置裁剪区域
    *  @param rect          浮点裁剪区域
    *  @return 是否完成设置
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func setClip (rect:FRect):Bool;
    /**
    *  @brief 设置裁剪区域
    *  @param rect          裁剪区域
    *  @return 是否完成设置
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func setClip (rect:Rect):Bool;
    /**
    *  @brief 清理裁剪区域
    *  @return 是否需要清理并清理成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func clearClip ():Bool;
    /**
    *  @brief 是否存在裁剪区域
    *  @return 是否存在裁剪区域
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    func haveClip ():Bool;
    /**
    *  @brief 裁剪区域内操作
    *  @param rect          裁剪区域
    *  @param callback      回调函数
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 本方法内包含 setClip() 和 clearClip() 方法，直接在内部进行裁剪区域操作即可
    */
    func clip<T>(rect:IRect<T>,callback:()->Unit):Bool{
        if(let Some(rect) <- (rect as Rect) && setClip(rect)){
            callback()
            return clearClip()
        }else if(let Some(rect) <- (rect as FRect) && setClip(rect)){
            callback()
            return clearClip()
        }else{
            false
        }
    }
    /**
    *  @brief 裁剪区域内进行绘制操作
    *  @param rect          裁剪区域
    *  @param callback      回调函数
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @attention 本方法内包含 setClip() 和 clearClip() 方法，直接在内部进行裁剪区域操作即可
    */
    func drawClip<T>(rect:IRect<T>,callback:()->Unit):Bool{
        draw {
            clip(rect){
                callback()
            }
        }
    }
}