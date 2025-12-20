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

sealed /*仅包内继承*/ abstract /*抽象类*/ /*public open*/ class SurfaceCore <: SfcSubObjBase & IDraw & ICreater{
    internal init(){
        super(CPointer<Unit>(),SfcSubObjType.Renderer)
    }
    internal init(oPtr:CPointer<Unit>,oType:SfcSubObjType){
        super(oPtr,oType)
    }

    // -- 以下为渲染器方法
    // 获取渲染表面的尺寸信息
    internal func getRectInner():RECT{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiSfcutsClassGetRect(objPtr) }
    }
    public func getRect():Rect{
        return Rect.toClass(getRectInner())
    }
    public func getSize():Size{
        return Rect.toClass(getRectInner()).size
    }



    public func beginDraw():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassBeginDraw(objPtr) }
    }
    internal func endDrawInner():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassEndDraw(objPtr) }
    }
    public func endDraw():Bool{
        let retv = endDrawInner()
        // 解共享渲染锁
		unsafe{ rApiDttClassUnlockRender(this.objPtr) }
        return retv
    }
    public func clear(r:Float32,g:Float32,b:Float32,a:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassClear(objPtr,r,g,b,a) }
    }
    public func clear(rgba:Color):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassClear(objPtr,rgba.r,rgba.g,rgba.b,rgba.a) }
    }
    public func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawLine (objPtr,x1,y1,x2,y2,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawLine (pos1:FPoint, pos2:FPoint, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawLine(
            pos1.x,pos1.y,
            pos2.x,pos2.y,
            brush,strokeStyle:strokeStyle
        )
    }
    public func drawLine (pos1:Point, pos2:Point, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawLine(
            Float32(pos1.x),Float32(pos1.y),
            Float32(pos2.x),Float32(pos2.y),
            brush,strokeStyle:strokeStyle
        )
    }
    public func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawRectangle (objPtr,x,y,width,height,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawRectangle (rect:FRect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public func drawRectangle (rect:Rect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush,
            strokeStyle:strokeStyle
        )
    }
    public func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawEllipseHW (objPtr,x,y,width,height,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawEllipse (rect:FRect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipse(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public func drawEllipse (rect:Rect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipse(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush,
            strokeStyle:strokeStyle
        )
    }
    public func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawEllipseR (objPtr,x,y,xRadius,yRadius,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawEllipseRadius (point:FPoint, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipseRadius(point.x,point.y,xRadius,yRadius,brush,strokeStyle:strokeStyle)
    }
    public func drawEllipseRadius (point:Point, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipseRadius(Float32(point.x),Float32(point.y),xRadius,yRadius,brush,strokeStyle:strokeStyle)
    }
    public func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawRoundedRectangle (rect:FRect, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRoundedRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            xRadius,yRadius,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public func drawRoundedRectangle (rect:Rect, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRoundedRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            xRadius,yRadius,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public func drawPath (path:Path, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !path.isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawPath (objPtr,
                path.objPtr,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRectangle (objPtr,x,y,width,height,
                brush.objPtr
            ) 
        }
    }
    public func fillRectangle (rect:FRect, brush:Brush):Bool{
        return fillRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush
        )
    }
    public func fillRectangle (rect:Rect, brush:Brush):Bool{
        return fillRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush
        )
    }
    public func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillEllipseHW (objPtr,x,y,width,height,
                brush.objPtr
            ) 
        }
    }
    public func fillEllipse (rect:FRect, brush:Brush):Bool{
        return fillEllipse(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush
        )
    }
    public func fillEllipse (rect:Rect, brush:Brush):Bool{
        return fillEllipse(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush
        )
    }
    public func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillEllipseR (objPtr,x,y,xRadius,yRadius,
                brush.objPtr
            ) 
        }
    }
    public func fillEllipseRadius (point:FPoint, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillEllipseRadius(point.x,point.y,xRadius,yRadius,brush)
    }
    public func fillEllipseRadius (point:Point, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillEllipseRadius(Float32(point.x),Float32(point.y),xRadius,yRadius,brush)
    }
    public func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                brush.objPtr
            ) 
        }
    }
    public func fillRoundedRectangle (rect:FRect, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillRoundedRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            xRadius,yRadius,
            brush
        )
    }
    public func fillRoundedRectangle (rect:Rect, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillRoundedRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            xRadius,yRadius,
            brush
        )
    }
    public func fillPath (path:Path, brush:Brush):Bool{
        if(!isValid() || !path.isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillPath (objPtr,
                path.objPtr,
                brush.objPtr
            ) 
        }
    }
    public func fillOpacityMask (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, mask:Image, brush:Brush, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32):Bool{
        if(!isValid() || !mask.isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        var tmp:Bool = false
        if(mask.objType == SfcSubObjType.Bitmap){
            tmp = unsafe{ rApiDttClassFillOpacityMaskBmp (
                objPtr,
                destX,destY,destWidth,destHeight,
                mask.objPtr,brush.objPtr,
                srcX,srcY,srcWidth,srcHeight
            ) }
        }else if(mask.objType == SfcSubObjType.Layer){
            tmp = unsafe{ rApiDttClassFillOpacityMaskLay (
                objPtr,
                destX,destY,destWidth,destHeight,
                mask.objPtr,brush.objPtr,
                srcX,srcY,srcWidth,srcHeight
            ) }
        }
        return tmp
    }
    public func fillOpacityMask (destRect:FRect, mask:Image, brush:Brush, srcRect:FRect):Bool{
        fillOpacityMask(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            mask,brush,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top
        )
    }
    public func fillOpacityMask (destRect:Rect, mask:Image, brush:Brush, srcRect:Rect):Bool{
        fillOpacityMask(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            mask,brush,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top)
        )
    }
    public func fillOpacityMask (rectDestSrc:FRect, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            mask,brush,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
        )
    }
    public func fillOpacityMask (rectDestSrc:Rect, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            mask,brush,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
        )
    }
    public func fillOpacityMask (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            mask,brush,
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc
        )
    }
    public func fillRadialGradient (x:Float32, y:Float32, width:Float32, height:Float32,center:Brush ,side:Brush):Bool{
        if(!isValid() || !center.isValid() || !side.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRadialGradient (objPtr,x,y,width,height,center.objPtr,side.objPtr) 
        }
    }
    public func fillRadialGradient (rect:FRect,center:Brush ,side:Brush):Bool{
        return fillRadialGradient(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            center,side
        )
    }
    public func fillRadialGradient (rect:Rect,center:Brush ,side:Brush):Bool{
        return fillRadialGradient(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            center,side
        )
    }
    public func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, layer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(alpha >= 1.0){
            return unsafe{ 
                rApiDttClassPushLayer (
                    objPtr,destX,destY,destWidth,destHeight,layer.objPtr,srcX,srcY,srcWidth,srcHeight
                ) 
            }
        }else{
            return unsafe{ 
                rApiDttClassPushLayerA (
                    objPtr,destX,destY,destWidth,destHeight,layer.objPtr,srcX,srcY,srcWidth,srcHeight,alpha
                ) 
            }
        }
    }
    public func pushLayer (destRect:FRect, layer:Layer, srcRect:FRect, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            layer,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top,
            alpha:alpha
        )
    }
    public func pushLayer (destRect:Rect, layer:Layer, srcRect:Rect, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            layer,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top),
            alpha:alpha
        )
    }
    public func pushLayer (rectDestSrc:FRect, layer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            layer,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            alpha:alpha
        )
    }
    public func pushLayer (rectDestSrc:Rect, layer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            layer,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            alpha:alpha
        )
    }
    public func pushLayer (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, layer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            layer,
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            alpha:alpha
        )
    }
    public func drawBitmap (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, bitmap:Bitmap, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
        if(!isValid() || !bitmap.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawBitmap (
                objPtr,destX,destY,destWidth,destHeight,bitmap.objPtr,srcX,srcY,srcWidth,srcHeight,alpha
            ) 
        }
    }
    public func drawBitmap (destRect:FRect, bitmap:Bitmap, srcRect:FRect, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            bitmap,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top,
            alpha:alpha
        )
    }
    public func drawBitmap (destRect:Rect, bitmap:Bitmap, srcRect:Rect, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            bitmap,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top),
            alpha:alpha
        )
    }
    public func drawBitmap (rectDestSrc:FRect, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            bitmap,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            alpha:alpha
        )
    }
    public func drawBitmap (rectDestSrc:Rect, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            bitmap,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            alpha:alpha
        )
    }
    public func drawBitmap (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, heightDestSrc:Float32, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            xDestSrc,xDestSrc,widthDestSrc,heightDestSrc,
            bitmap,
            xDestSrc,xDestSrc,widthDestSrc,heightDestSrc,
            alpha:alpha
        )
    }
    public func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,originX!:Float32 = 0.0,originY!:Float32 = 0.0):Bool{
        if(!isValid() || !pTcore.isValid() || !brush.isValid() || !dwTxtLy.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawTexts (
                objPtr,pTcore.objPtr,brush.objPtr,dwTxtLy.objPtr,originX,originY
            ) 
        }
    }
    public func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,origin:FPoint):Bool{
        drawTexts(pTcore,brush,dwTxtLy,originX:origin.x,originY:origin.y)
    }
    public func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,origin:Point):Bool{
        drawTexts(pTcore,brush,dwTxtLy,originX:Float32(origin.x),originY:Float32(origin.y))
    }





    /**
    *  @brief 设置矩阵
    *  @param transform 矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setTransform(transform:Matrix):Unit{
        if(!isValid() || !transform.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetTransform(objPtr,transform.objPtr) }
    }
    /**
    *  @brief 获取矩阵
    *  @param transform 矩阵
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getTransform(transform:Matrix):Unit{
        if(!isValid() || !transform.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassGetTransform(objPtr,transform.objPtr) }
    }
    /**
    *  @brief 矩阵属性
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public mut prop transform:Matrix{
        get(){
            let tmp = Matrix()
            getTransform(tmp)
            return tmp
        }
        set(v){
            setTransform(v)
        }
    }
    /**
    *  @brief 设置抗锯齿模式
    *  @param antialias 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setAntialias(antialias:Antialias):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetAntialiasMode(objPtr,UInt32(Antialias.e2Num(antialias))) }
    }
    /**
    *  @brief 获取抗锯齿模式
    *  @return 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getAntialias():Antialias{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Antialias.num2e( UInt8(unsafe{ rApiDttClassGetAntialiasMode(objPtr) }) )
    }
    /**
    *  @brief 抗锯齿模式属性
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public mut prop antialias:Antialias{
        get(){
            getAntialias()
        }
        set(v){
            setAntialias(v)
        }
    }
    public func setClip (x:Float32, y:Float32, width:Float32, height:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassSetClip (objPtr,x,y,width,height) 
        }
    }
    public func setClip (rect:FRect):Bool{
        setClip(rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
    }
    public func setClip (rect:Rect):Bool{
        setClip(Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top))
    }
    public func clearClip ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassClearClip (objPtr) 
        }
    }
    public func haveClip ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassHaveClip (objPtr) 
        }
    }
    /**
    *  @brief 保存当前渲染内容到文件中
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(left:Int32, top:Int32, width:Int32, height:Int32,uri:String, format:ImgFormat):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ ruStrToWStr(uri) }
        let tmp:Bool = unsafe{ rApiSfcutsClassSaveSurfaceToFile(objPtr,left,top,width,height, str, ImgFormat.e2Num(format)) }
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return tmp
    }
    /**
    *  @brief 保存当前渲染内容到文件中
    *  @param rect   矩形
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:Rect,uri:String, format:ImgFormat):Bool{
        return saveImgToFile(
            rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            uri,format
        )
    }
    /**
    *  @brief 保存当前渲染内容到文件中
    *  @param rect   浮点矩形
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:FRect,uri:String, format:ImgFormat):Bool{
        return saveImgToFile(
            Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            uri,format
        )
    }
    /**
    *  @brief 保存当前渲染内容到内存位图中
    *  @param ref    内存位图
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,left:Int32, top:Int32, width:Int32, height:Int32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp = unsafe{ rApiSfcutsClassSaveSurfaceToMemory(objPtr,left,top,width,height) }
        if(tmp.isNotNull()){
            ref.release()
            ref.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    /**
    *  @brief 保存当前渲染内容到内存位图中
    *  @param ref    内存位图
    *  @param rect   矩形
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:Rect):Bool{
        return saveImgToMember(
            ref,rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top
        )
    }
    /**
    *  @brief 保存当前渲染内容到内存位图中
    *  @param ref    内存位图
    *  @param rect   浮点矩形
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:FRect):Bool{
        return saveImgToMember(
            ref,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top)
        )
    }
    /**
    *  @brief 保存 图像内容 到文件中
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @param img    位图
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(left:Int32, top:Int32, width:Int32, height:Int32,img:Image,uri:String, format:ImgFormat):Bool{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ ruStrToWStr(uri) }
        var tmp:Bool = false
        if(img.objType == SfcSubObjType.Bitmap){
            tmp = unsafe{ rApiSfcutsClassSaveBitmapToFile(objPtr,left,top,width,height,img.objPtr,str, ImgFormat.e2Num(format)) }
        }else if(img.objType == SfcSubObjType.Layer){
            tmp = unsafe{ rApiSfcutsClassSaveLayerToFile(objPtr,left,top,width,height,img.objPtr,str, ImgFormat.e2Num(format)) }
        }
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return tmp
    }
    /**
    *  @brief 保存 图像内容 到文件中
    *  @param rect   矩形
    *  @param bitmap 位图
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:Rect,img:Image,uri:String, format:ImgFormat):Bool{
        return saveImgToFile(
            rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            img,uri,format
        )
    }
    /**
    *  @brief 保存 图像内容 到文件中
    *  @param rect   浮点矩形
    *  @param bitmap 位图
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:FRect,img:Image,uri:String, format:ImgFormat):Bool{
        return saveImgToFile(
            Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            img,uri,format
        )
    }
    /**
    *  @brief 保存 图像内容 到内存位图中
    *  @param ref    内存位图
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @param bitmap 位图
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,left:Int32, top:Int32, width:Int32, height:Int32,img:Image):Bool{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        var tmp:RgfMemBitmap = RgfMemBitmap()
        if(img.objType == SfcSubObjType.Bitmap){
            tmp = unsafe{ rApiSfcutsClassSaveBitmapToMemory(objPtr,left,top,width,height,img.objPtr) }
        }else if(img.objType == SfcSubObjType.Layer){
            tmp = unsafe{ rApiSfcutsClassSaveLayerToMemory(objPtr,left,top,width,height,img.objPtr) }
        }
        if(tmp.isNotNull()){
            ref.release()
            ref.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    /**
    *  @brief 保存 图像内容 到内存位图中
    *  @param ref    内存位图
    *  @param rect   矩形
    *  @param bitmap 位图
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:Rect,img:Image):Bool{
        return saveImgToMember(
            ref,rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            img
        )
    }
    /**
    *  @brief 保存 图像内容 到内存位图中
    *  @param ref    内存位图
    *  @param rect   浮点矩形
    *  @param bitmap 位图
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:FRect,img:Image):Bool{
        return saveImgToMember(
            ref,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            img
        )
    }




    // 创建纯色画刷
    public func createSolidColorBrush(r:Float32 , g:Float32, b:Float32, a:Float32, width:Float32):SolidColorBrush{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return SolidColorBrush(unsafe{ rApiDctClassCreateSolidColorBrush(objPtr,r,g,b,a,width) })
    }
    public func createSolidColorBrush(color:Color, width:Float32):SolidColorBrush{
        return createSolidColorBrush(color.r,color.g,color.b,color.a,width)
    }
    public func createSolidColorBrush(ref:SolidColorBrush,r:Float32 , g:Float32, b:Float32, a:Float32, width:Float32):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateSolidColorBrush(objPtr,r,g,b,a,width) }
        return this
    }
    public func createSolidColorBrush(ref:SolidColorBrush,color:Color, width:Float32):SurfaceCore{
        createSolidColorBrush(ref,color.r,color.g,color.b,color.a,width)
    }
    // 创建线性渐变画刷
    public func createLinearGradientBrush (
        startColor:Color, 
        endColor:Color, 
        startPoint:FPoint, 
        endPoint:FPoint,
        midPctColor!:Array<ColorPct> = Array<ColorPct>(),
        useGammaCorrection!:Bool = false
    ):LinearGradientBrush{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(midPctColor.size > 0){
            let len = midPctColor.size
            let colorArray:CPointer<ColorF> = unsafe{ LibC.malloc<ColorF>(count:len) } 
            let pointArray:CPointer<Float32> = unsafe{ LibC.malloc<Float32>(count:len) } 
            for(i in 0..len : 1){
                unsafe{ 
                    colorArray.write(i,midPctColor[i].color.toStruct()) 
                    pointArray.write(i,midPctColor[i].percentage) 
                }
            }
            let objTmp = LinearGradientBrush(unsafe{ rApiDctClassCreateLinearGradientBrush(
                objPtr,
                startColor.toStruct(),
                endColor.toStruct(),
                startPoint.toStruct(),
                endPoint.toStruct(),
                colorArray,
                pointArray,
                Int32(len),
                useGammaCorrection
            ) })
            unsafe{
                LibC.free(colorArray)
                LibC.free(pointArray)
            }
            return objTmp
        }else{
            return LinearGradientBrush(unsafe{ rApiDctClassCreateLinearGradientBrush(
                objPtr,
                startColor.toStruct(),
                endColor.toStruct(),
                startPoint.toStruct(),
                endPoint.toStruct(),
                CPointer<ColorF>(),
                CPointer<Float32>(),
                0,
                useGammaCorrection
            ) })
        }
    }
    public func createLinearGradientBrush (
        ref:LinearGradientBrush,
        startColor:Color, 
        endColor:Color, 
        startPoint:FPoint, 
        endPoint:FPoint,
        midPctColor!:Array<ColorPct> = Array<ColorPct>(),
        useGammaCorrection!:Bool = false
    ):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(midPctColor.size > 0){
            let len = midPctColor.size
            let colorArray:CPointer<ColorF> = unsafe{ LibC.malloc<ColorF>(count:len) } 
            let pointArray:CPointer<Float32> = unsafe{ LibC.malloc<Float32>(count:len) } 
            for(i in 0..len : 1){
                unsafe{ 
                    colorArray.write(i,midPctColor[i].color.toStruct()) 
                    pointArray.write(i,midPctColor[i].percentage) 
                }
            }
            ref.objPtr = unsafe{ rApiDctClassCreateLinearGradientBrush(
                objPtr,
                startColor.toStruct(),
                endColor.toStruct(),
                startPoint.toStruct(),
                endPoint.toStruct(),
                colorArray,
                pointArray,
                Int32(len),
                useGammaCorrection
            ) }
            unsafe{
                LibC.free(colorArray)
                LibC.free(pointArray)
            }
        }else{
            ref.objPtr = unsafe{ rApiDctClassCreateLinearGradientBrush(
                objPtr,
                startColor.toStruct(),
                endColor.toStruct(),
                startPoint.toStruct(),
                endPoint.toStruct(),
                CPointer<ColorF>(),
                CPointer<Float32>(),
                0,
                useGammaCorrection
            ) }
        }
        return this
    }
    // 创建位图画刷
    public func createBitmapBrush (img:Image):BitmapBrush{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(img.objType == SfcSubObjType.Bitmap){
            return BitmapBrush(unsafe{ rApiDctClassCreateBitmapBrush(objPtr,img.objPtr) })
        }else if(img.objType == SfcSubObjType.Layer){
            return BitmapBrush(unsafe{ rApiDctClassCreateBitmapBrushLay(objPtr,img.objPtr) })
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    public func createBitmapBrush (ref:BitmapBrush,img:Image):SurfaceCore{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(img.objType == SfcSubObjType.Bitmap){
            ref.objPtr = unsafe{ rApiDctClassCreateBitmapBrush(objPtr,img.objPtr) }
            return this
        }else if(img.objType == SfcSubObjType.Layer){
            ref.objPtr = unsafe{ rApiDctClassCreateBitmapBrushLay(objPtr,img.objPtr) }
            return this
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    // 创建线段风格
    public func createStrokeStyle(
        startCap!:CapStyle = CapStyle.Flat,
        endCap!:CapStyle = CapStyle.Flat,
        dashCap!:CapStyle = CapStyle.Flat,
        lineJoin!:LineJoin = LineJoin.Miter,
        miterLimit!:Float32 = 1.0,
        dashStyle!:DashStyle = DashStyle.Solid,
        dashOffset!:Float32 = 0.0,
        dashes!:Array<Float32> = Array<Float32>()// inout VArray<Float32, $*>
    ):StrokeStyle{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(dashes.size > 0){
            let len = dashes.size
            let dashesArray:CPointer<Float32> = unsafe{ LibC.malloc<Float32>(count:dashes.size) } 
            for(i in 0..len : 1){
                unsafe{ dashesArray.write(i,dashes[i]) }
            }
            let objTmp = StrokeStyle(
                unsafe{ rApiDctClassCreateStrokeStyle(
                    objPtr,
                    CapStyle.e2Num(startCap),
                    CapStyle.e2Num(endCap),
                    CapStyle.e2Num(dashCap),
                    LineJoin.e2Num(lineJoin),
                    miterLimit,
                    DashStyle.e2Num(DashStyle.Custom),
                    dashOffset,
                    dashesArray,
                    UInt32(len)
                ) },
                dashesArray,
                len
            )
            /*
                数组释放由新创建的对象接管
                unsafe{
                    LibC.free(dashesArray)
                }
            */
            return objTmp
        }else{
            return StrokeStyle(
                unsafe{ rApiDctClassCreateStrokeStyle(
                    objPtr,
                    CapStyle.e2Num(startCap),
                    CapStyle.e2Num(endCap),
                    CapStyle.e2Num(dashCap),
                    LineJoin.e2Num(lineJoin),
                    miterLimit,
                    DashStyle.e2Num(dashStyle),
                    dashOffset,
                    CPointer<Float32>(),
                    0,
                ) },
                CPointer<Float32>(),0
            )
        }
    }
    public func createStrokeStyle(
        ref:StrokeStyle,
        startCap!:CapStyle = CapStyle.Flat,
        endCap!:CapStyle = CapStyle.Flat,
        dashCap!:CapStyle = CapStyle.Flat,
        lineJoin!:LineJoin = LineJoin.Miter,
        miterLimit!:Float32 = 1.0,
        dashStyle!:DashStyle = DashStyle.Solid,
        dashOffset!:Float32 = 0.0,
        dashes!:Array<Float32> = Array<Float32>()// inout VArray<Float32, $*>
    ):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(dashes.size > 0){
            let len = dashes.size
            let dashesArray:CPointer<Float32> = unsafe{ LibC.malloc<Float32>(count:dashes.size) } 
            for(i in 0..len : 1){
                unsafe{ dashesArray.write(i,dashes[i]) }
            }
            ref.objPtr = unsafe{ rApiDctClassCreateStrokeStyle(
                    objPtr,
                    CapStyle.e2Num(startCap),
                    CapStyle.e2Num(endCap),
                    CapStyle.e2Num(dashCap),
                    LineJoin.e2Num(lineJoin),
                    miterLimit,
                    DashStyle.e2Num(DashStyle.Custom),
                    dashOffset,
                    dashesArray,
                    UInt32(len)
                ) }
            ref.initCall(dashesArray,len)
            /*
                数组释放由新创建的对象接管
                unsafe{
                    LibC.free(dashesArray)
                }
            */
        }else{
            ref.objPtr = unsafe{ rApiDctClassCreateStrokeStyle(
                    objPtr,
                    CapStyle.e2Num(startCap),
                    CapStyle.e2Num(endCap),
                    CapStyle.e2Num(dashCap),
                    LineJoin.e2Num(lineJoin),
                    miterLimit,
                    DashStyle.e2Num(dashStyle),
                    dashOffset,
                    CPointer<Float32>(),
                    0,
                ) }
            /*无需置入空数据，前面释放自动清空
            ref.dashesArray = CPointer<Float32>()
            ref.dashesArraySize = 0*/
        }
        return this
    }
    // 创建位图
    public func createBitmap(width:Int32, height:Int32):Bitmap{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Bitmap(unsafe{ rApiDctClassCreateBitmap(objPtr,width,height) })
    }
    public func createBitmap(size:Size):Bitmap{
        return createBitmap(size.width,size.height)
    }
    public func createBitmap(ref:Bitmap,width:Int32, height:Int32):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release();
        ref.objPtr = unsafe{ rApiDctClassCreateBitmap(objPtr,width,height) }
        return this
    }
    public func createBitmap(ref:Bitmap,size:Size):SurfaceCore{
        return createBitmap(ref,size.width,size.height)
    }
    // 创建位图(从文件)
    public func createBitmap(uri:String):Bitmap{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let uriPtr:LPWSTR = unsafe{ ruStrToWStr(uri) }
        let tmp:Bitmap = Bitmap(unsafe{ rApiDctClassCreateBitmapFromFile(objPtr,uriPtr) })
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
        return tmp;
    }
    public func createBitmap(ref:Bitmap,uri:String):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        let uriPtr:LPWSTR = unsafe{ ruStrToWStr(uri) }
        ref.objPtr = unsafe{ rApiDctClassCreateBitmapFromFile(objPtr,uriPtr) }
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
        return this
    }
    public func createBitmap (memBmp:MemBitmap):Bitmap{
        if(!isValid() || !memBmp.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp:Bitmap = Bitmap(unsafe{ rApiDctClassCreateBitmapFromMemory(objPtr,memBmp.objPtr) })
        return tmp;
    }
    public func createBitmap (ref:Bitmap,memBmp:MemBitmap):SurfaceCore{
        if(!isValid() || !memBmp.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateBitmapFromMemory(objPtr,memBmp.objPtr) }
        return this
    }
    // 刷新位图
    public func refreshBitmap(ref:Bitmap,data:CPointer<UInt8>, pitch:UInt32, width:UInt32, height:UInt32):Bool{
        if(!isValid() || !ref.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let retv:Bool = unsafe{ rApiDctClassRefreshBitmap(objPtr,ref.objPtr,data,pitch,width,height) }
        if(!retv){
            // 如果刷新位图失败，就释放位图对象
            ref.release()
        }
        return retv
    }
    // 创建路径
    public func createPath():Path{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Path(unsafe{ rApiDctClassCreatePath(objPtr) })
    }
    public func createPath(ref:Path):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreatePath(objPtr) }
        return this
    }
    // 创建图层
    public func createLayer (width:Int32, height:Int32):Layer{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Layer(unsafe{ rApiDctClassCreateLayer(objPtr,width,height) })
    }
    public func createLayer (size:Size):Layer{
        return createLayer(size.width,size.height) 
    }
    public func createLayer (ref:Layer,width:Int32, height:Int32):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateLayer(objPtr,width,height) }
        return this
    }
    public func createLayer (ref:Layer,size:Size):SurfaceCore{
        createLayer(ref,size.width,size.height) 
    }
    // 重置图层尺寸
    public func resetLayerSize (layer:Layer,width:Int32, height:Int32, copyBitmap!:Bool = true):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp:RgfLayer = unsafe{ rApiDctClassReSetLayerSize(objPtr,layer.objPtr,0,0, 0,0,width,height,copyBitmap) }
        if(tmp.isNotNull()){
            layer.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    public func resetLayerSize (layer:Layer,size:Size, copyBitmap!:Bool = true):Bool{
        return resetLayerSize(layer,size.width,size.height,copyBitmap:copyBitmap)
    }
    public func resetLayerSize (layer:Layer,left:Int32, top:Int32, width:Int32, height:Int32, copyBitmap!:Bool = true):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp:RgfLayer = unsafe{ rApiDctClassReSetLayerSize(objPtr,layer.objPtr,0,0,left,top,width,height,copyBitmap) }
        if(tmp.isNotNull()){
            layer.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    public func resetLayerSize (layer:Layer,rect:Rect, copyBitmap!:Bool = true):Bool{
        return resetLayerSize(layer,rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,copyBitmap:copyBitmap)
    }
    public func resetLayerSize (layer:Layer,rect:FRect, copyBitmap!:Bool = true):Bool{
        return resetLayerSize(layer,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top),copyBitmap:copyBitmap)
    }
    public func resetLayerSize (layer:Layer,destX:Int32, destY:Int32, srcX:Int32, srcY:Int32, width:Int32, height:Int32, copyBitmap!:Bool = true):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp:RgfLayer = unsafe{ rApiDctClassReSetLayerSize(objPtr,layer.objPtr,destX,destY,srcX,srcY,width,height,copyBitmap) }
        if(tmp.isNotNull()){
            layer.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    public func resetLayerSize (layer:Layer,dest:Point,rect:Rect, copyBitmap!:Bool = true):Bool{
        return resetLayerSize(layer,dest.x,dest.y,rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,copyBitmap:copyBitmap)
    }
    public func resetLayerSize (layer:Layer,dest:FPoint,rect:FRect, copyBitmap!:Bool = true):Bool{
        return resetLayerSize(layer,Int32(dest.x),Int32(dest.y),Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left),Int32(rect.bottom - rect.top),copyBitmap:copyBitmap)
    }
    // 创建文本核心
    public func createTextCore(gamma!:Float32 = 1.8,enhancedContrast!:Float32 = 0.5,clearTypeLevel!:Float32 = 0.5,renderingMode!:RenderingMode = RenderingMode.Default):TextCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return TextCore(unsafe{ rApiDctClassCreateTextCore(objPtr,gamma,enhancedContrast,clearTypeLevel,RenderingMode.e2Num(renderingMode)) })
    }
    public func createTextCore(ref:TextCore,gamma!:Float32 = 1.8,enhancedContrast!:Float32 = 0.5,clearTypeLevel!:Float32 = 0.5,renderingMode!:RenderingMode = RenderingMode.Default):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateTextCore(objPtr,gamma,enhancedContrast,clearTypeLevel,RenderingMode.e2Num(renderingMode)) }
        return this
    }
    // 创建文本行内对象
    public func createTextInlineObject(x:Float32,y:Float32,width:Float32,height:Float32,img:Image):TextInlineObj{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(img.objType == SfcSubObjType.Bitmap){
            return TextInlineObj(unsafe{ rApiDctClassCreateTextInlineObject(objPtr,x,y,width,height,img.objPtr) })
        }else if(img.objType == SfcSubObjType.Layer){
            return TextInlineObj(unsafe{ rApiDctClassCreateTextInlineObjectLay(objPtr,x,y,width,height,img.objPtr) })
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    public func createTextInlineObject(rect:FRect, img:Image):TextInlineObj{
        return createTextInlineObject(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            img
        )
    }
    public func createTextInlineObject(rect:Rect, img:Image):TextInlineObj{
        return createTextInlineObject(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            img
        )
    }
    public func createTextInlineObject(ref:TextInlineObj,x:Float32,y:Float32,width:Float32,height:Float32,img:Image):SurfaceCore{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(img.objType == SfcSubObjType.Bitmap){
            ref.objPtr = unsafe{ rApiDctClassCreateTextInlineObject(objPtr,x,y,width,height,img.objPtr) }
            return this
        }else if(img.objType == SfcSubObjType.Layer){
            ref.objPtr = unsafe{ rApiDctClassCreateTextInlineObjectLay(objPtr,x,y,width,height,img.objPtr) }
            return this
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    public func createTextInlineObject(ref:TextInlineObj,rect:FRect, img:Image):SurfaceCore{
        createTextInlineObject(
            ref,
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            img
        )
    }
    public func createTextInlineObject(ref:TextInlineObj,rect:Rect, img:Image):SurfaceCore{
        createTextInlineObject(
            ref,
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            img
        )
    }
    // 创建文本格式
    public func createTextFormat(size:Float32,familyName!:String = "",locale!:String = "",weight!:FontWeight = FontWeight.Normal,style!:FontStyle = FontStyle.Normal,stretch!:FontStretch = FontStretch.Normal):TextFormat{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fName:LPWSTR = unsafe{ ruStrToWStr(familyName) }
        let locName:LPWSTR = unsafe{ ruStrToWStr(locale) }
        let tmp:TextFormat = TextFormat(unsafe{ 
            rApiDctClassCreateTextFormat(
                objPtr,
                fName,
                CPointer<Unit>(),
                FontWeight.e2Num(weight),
                FontStyle.e2Num(style),
                FontStretch.e2Num(stretch),
                size,
                locName
            )
        })
        unsafe{
            rApiReleaseWcharStr(fName)
            rApiReleaseWcharStr(locName)
        }
        return tmp
    }
    public func createTextFormat(ref:TextFormat,size:Float32,familyName!:String = "",locale!:String = "",weight!:FontWeight = FontWeight.Normal,style!:FontStyle = FontStyle.Normal,stretch!:FontStretch = FontStretch.Normal):SurfaceCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        let fName:LPWSTR = unsafe{ ruStrToWStr(familyName) }
        let locName:LPWSTR = unsafe{ ruStrToWStr(locale) }
        ref.objPtr = unsafe{ 
            rApiDctClassCreateTextFormat(
                objPtr,
                fName,
                CPointer<Unit>(),
                FontWeight.e2Num(weight),
                FontStyle.e2Num(style),
                FontStretch.e2Num(stretch),
                size,
                locName
            )
        }
        unsafe{
            rApiReleaseWcharStr(fName)
            rApiReleaseWcharStr(locName)
        }
        return this
    }
    // 创建文本布局
    public func createTextLayout(string:String,format:TextFormat,maxWidth:Float32,maxHeight:Float32):TextLayout{
        if(!isValid() || !format.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ ruStrToWStr(string) }
        let tmp:TextLayout = TextLayout(unsafe{ 
                rApiDctClassCreateTextLayout(
                    objPtr,str,rApiWcharslen(str),format.objPtr,maxWidth,maxHeight
                )
            },
            string
        )
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return tmp
    }
    public func createTextLayout(string:String,format:TextFormat,maxSize:Size):TextLayout{
        return createTextLayout(string,format,Float32(maxSize.width),Float32(maxSize.height))
    }
    public func createTextLayout(ref:TextLayout,string:String,format:TextFormat,maxWidth:Float32,maxHeight:Float32):SurfaceCore{
        if(!isValid() || !format.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        let str:LPWSTR = unsafe{ ruStrToWStr(string) }
        ref.objPtr = unsafe{ 
            rApiDctClassCreateTextLayout(
                objPtr,str,rApiWcharslen(str),format.objPtr,maxWidth,maxHeight
            )
        }
        ref.initCall(string)
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return this
    }
    public func createTextLayout(ref:TextLayout,string:String,format:TextFormat,maxSize:Size):SurfaceCore{
        createTextLayout(ref,string,format,Float32(maxSize.width),Float32(maxSize.height))
    }
}
/**
*  @brief 窗口渲染表面
*/
public open class Surface <: SurfaceCore{  }