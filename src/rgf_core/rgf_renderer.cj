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
import rgf.rgf_core.win_def.*

sealed /*仅包内继承*/ abstract /*抽象类*/ /*public open*/ class RgfRendererCore <: RgfSfcSubObjBase & IDrawContent & IDrawCreater{
    internal init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.Renderer)
    }
    internal init(oPtr:CPointer<Unit>,oType:RgfSfcSubObjType){
        super(oPtr,oType)
    }

    // -- 以下为渲染器方法
    // 获取渲染表面的尺寸信息
    internal func getRectInner():RECT{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiSfcutsClassGetRect(objPtr) }
    }
    public func getRect():RgfRect{
        return RgfRect.toClass(getRectInner())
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
    public func clear(rgba:RgfFColor):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassClear(objPtr,rgba.r,rgba.g,rgba.b,rgba.a) }
    }
    public func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !pBrush.isValid() || (pStrokeStyle.isSome() && !pStrokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawLine (objPtr,x1,y1,x2,y2,
                pBrush.objPtr,
                if(pStrokeStyle.isNone()){ RgfStrokeStyle() }else{ pStrokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawLine (pos1:RgfFPoint, pos2:RgfFPoint, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawLine(
            pos1.x,pos1.y,
            pos2.x,pos2.y,
            pBrush,pStrokeStyle:pStrokeStyle
        )
    }
    public func drawLine (pos1:RgfPoint, pos2:RgfPoint, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawLine(
            Float32(pos1.x),Float32(pos1.y),
            Float32(pos2.x),Float32(pos2.y),
            pBrush,pStrokeStyle:pStrokeStyle
        )
    }
    public func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !pBrush.isValid() || (pStrokeStyle.isSome() && !pStrokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawRectangle (objPtr,x,y,width,height,
                pBrush.objPtr,
                if(pStrokeStyle.isNone()){ RgfStrokeStyle() }else{ pStrokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawRectangle (rect:RgfFRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            pBrush,
            pStrokeStyle:pStrokeStyle
        )
    }
    public func drawRectangle (rect:RgfRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            pBrush,
            pStrokeStyle:pStrokeStyle
        )
    }
    public func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !pBrush.isValid() || (pStrokeStyle.isSome() && !pStrokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawEllipseHW (objPtr,x,y,width,height,
                pBrush.objPtr,
                if(pStrokeStyle.isNone()){ RgfStrokeStyle() }else{ pStrokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawEllipse (rect:RgfFRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipse(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            pBrush,
            pStrokeStyle:pStrokeStyle
        )
    }
    public func drawEllipse (rect:RgfRect, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipse(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            pBrush,
            pStrokeStyle:pStrokeStyle
        )
    }
    public func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !pBrush.isValid() || (pStrokeStyle.isSome() && !pStrokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawEllipseR (objPtr,x,y,xRadius,yRadius,
                pBrush.objPtr,
                if(pStrokeStyle.isNone()){ RgfStrokeStyle() }else{ pStrokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawEllipseRadius (point:RgfFPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipseRadius(point.x,point.y,xRadius,yRadius,pBrush,pStrokeStyle:pStrokeStyle)
    }
    public func drawEllipseRadius (point:RgfPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipseRadius(Float32(point.x),Float32(point.y),xRadius,yRadius,pBrush,pStrokeStyle:pStrokeStyle)
    }
    public func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !pBrush.isValid() || (pStrokeStyle.isSome() && !pStrokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                pBrush.objPtr,
                if(pStrokeStyle.isNone()){ RgfStrokeStyle() }else{ pStrokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func drawRoundedRectangle (rect:RgfFRect, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRoundedRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            xRadius,yRadius,
            pBrush,
            pStrokeStyle:pStrokeStyle
        )
    }
    public func drawRoundedRectangle (rect:RgfRect, xRadius:Float32, yRadius:Float32, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRoundedRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            xRadius,yRadius,
            pBrush,
            pStrokeStyle:pStrokeStyle
        )
    }
    public func drawPath (path:Path, pBrush:Brush, pStrokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !path.isValid() || !pBrush.isValid() || (pStrokeStyle.isSome() && !pStrokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawPath (objPtr,
                path.objPtr,
                pBrush.objPtr,
                if(pStrokeStyle.isNone()){ RgfStrokeStyle() }else{ pStrokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush):Bool{
        if(!isValid() || !pBrush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRectangle (objPtr,x,y,width,height,
                pBrush.objPtr
            ) 
        }
    }
    public func fillRectangle (rect:RgfFRect, pBrush:Brush):Bool{
        return fillRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            pBrush
        )
    }
    public func fillRectangle (rect:RgfRect, pBrush:Brush):Bool{
        return fillRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            pBrush
        )
    }
    public func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, pBrush:Brush):Bool{
        if(!isValid() || !pBrush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillEllipseHW (objPtr,x,y,width,height,
                pBrush.objPtr
            ) 
        }
    }
    public func fillEllipse (rect:RgfFRect, pBrush:Brush):Bool{
        return fillEllipse(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            pBrush
        )
    }
    public func fillEllipse (rect:RgfRect, pBrush:Brush):Bool{
        return fillEllipse(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            pBrush
        )
    }
    public func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool{
        if(!isValid() || !pBrush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillEllipseR (objPtr,x,y,xRadius,yRadius,
                pBrush.objPtr
            ) 
        }
    }
    public func fillEllipseRadius (point:RgfFPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool{
        return fillEllipseRadius(point.x,point.y,xRadius,yRadius,pBrush)
    }
    public func fillEllipseRadius (point:RgfPoint, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool{
        return fillEllipseRadius(Float32(point.x),Float32(point.y),xRadius,yRadius,pBrush)
    }
    public func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool{
        if(!isValid() || !pBrush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                pBrush.objPtr
            ) 
        }
    }
    public func fillRoundedRectangle (rect:RgfFRect, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool{
        return fillRoundedRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            xRadius,yRadius,
            pBrush
        )
    }
    public func fillRoundedRectangle (rect:RgfRect, xRadius:Float32, yRadius:Float32, pBrush:Brush):Bool{
        return fillRoundedRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            xRadius,yRadius,
            pBrush
        )
    }
    public func fillPath (path:Path, pBrush:Brush):Bool{
        if(!isValid() || !path.isValid() || !pBrush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillPath (objPtr,
                path.objPtr,
                pBrush.objPtr
            ) 
        }
    }
    public func fillOpacityMask (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, mask:Image, brush:Brush, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32):Bool{
        if(!isValid() || !mask.isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillOpacityMask (
                objPtr,
                destX,destY,destWidth,destHeight,
                mask.objPtr,brush.objPtr,
                srcX,srcY,srcWidth,srcHeight
            ) 
        }
    }
    public func fillOpacityMask (destRect:RgfFRect, mask:Image, brush:Brush, srcRect:RgfFRect):Bool{
        fillOpacityMask(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            mask,brush,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top
        )
    }
    public func fillOpacityMask (destRect:RgfRect, mask:Image, brush:Brush, srcRect:RgfRect):Bool{
        fillOpacityMask(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            mask,brush,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top)
        )
    }
    public func fillOpacityMask (rectDestSrc:RgfFRect, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            mask,brush,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
        )
    }
    public func fillOpacityMask (rectDestSrc:RgfRect, mask:Image, brush:Brush):Bool{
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
    public func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, pLayer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
        if(!isValid() || !pLayer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(alpha >= 1.0){
            return unsafe{ 
                rApiDttClassPushLayer (
                    objPtr,destX,destY,destWidth,destHeight,pLayer.objPtr,srcX,srcY,srcWidth,srcHeight
                ) 
            }
        }else{
            return unsafe{ 
                rApiDttClassPushLayerA (
                    objPtr,destX,destY,destWidth,destHeight,pLayer.objPtr,srcX,srcY,srcWidth,srcHeight,alpha
                ) 
            }
        }
    }
    public func pushLayer (destRect:RgfFRect, pLayer:Layer, srcRect:RgfFRect, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            pLayer,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top,
            alpha:alpha
        )
    }
    public func pushLayer (destRect:RgfRect, pLayer:Layer, srcRect:RgfRect, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            pLayer,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top),
            alpha:alpha
        )
    }
    public func pushLayer (rectDestSrc:RgfFRect, pLayer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            pLayer,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            alpha:alpha
        )
    }
    public func pushLayer (rectDestSrc:RgfRect, pLayer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            pLayer,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            alpha:alpha
        )
    }
    public func pushLayer (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, pLayer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            pLayer,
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
    public func drawBitmap (destRect:RgfFRect, bitmap:Bitmap, srcRect:RgfFRect, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            bitmap,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top,
            alpha:alpha
        )
    }
    public func drawBitmap (destRect:RgfRect, bitmap:Bitmap, srcRect:RgfRect, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            bitmap,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top),
            alpha:alpha
        )
    }
    public func drawBitmap (rectDestSrc:RgfFRect, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            bitmap,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            alpha:alpha
        )
    }
    public func drawBitmap (rectDestSrc:RgfRect, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            bitmap,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            alpha:alpha
        )
    }
    public func drawBitmap (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            bitmap,
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            alpha:alpha
        )
    }
    public func drawTexts(pTcore:TextCore,pBrush:Brush,pDwTxtLy:TextLayout,originX!:Float32 = 0.0,originY!:Float32 = 0.0):Bool{
        if(!isValid() || !pTcore.isValid() || !pBrush.isValid() || !pDwTxtLy.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawTexts (
                objPtr,pTcore.objPtr,pBrush.objPtr,pDwTxtLy.objPtr,originX,originY
            ) 
        }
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
    *  @brief 设置抗锯齿模式
    *  @param antialias 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func setAntialiasMode(antialias:RgfAntialiasMode):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetAntialiasMode(objPtr,UInt32(RgfAntialiasMode.e2Num(antialias))) }
    }
    /**
    *  @brief 获取抗锯齿模式
    *  @return 抗锯齿模式
    *  @exception 若请求时底层对象未创建，则抛出异常
    */
    public func getAntialiasMode():RgfAntialiasMode{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfAntialiasMode.num2e( UInt8(unsafe{ rApiDttClassGetAntialiasMode(objPtr) }) )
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
    public func saveImgToFile(left:Int32, top:Int32, width:Int32, height:Int32,uri:String, format:RgfImgFormat):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        let tmp:Bool = unsafe{ rApiSfcutsClassSaveSurfaceToFile(objPtr,left,top,width,height, str, RgfImgFormat.e2Num(format)) }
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
    public func saveImgToFile(rect:RgfRect,uri:String, format:RgfImgFormat):Bool{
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
    public func saveImgToFile(rect:RgfFRect,uri:String, format:RgfImgFormat):Bool{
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
    public func saveImgToMember(ref:MemBitmap,rect:RgfRect):Bool{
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
    public func saveImgToMember(ref:MemBitmap,rect:RgfFRect):Bool{
        return saveImgToMember(
            ref,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top)
        )
    }
    /**
    *  @brief 保存 位图内容 到文件中
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @param bitmap 位图
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(left:Int32, top:Int32, width:Int32, height:Int32,bitmap:Bitmap,uri:String, format:RgfImgFormat):Bool{
        if(!isValid() || !bitmap.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        let tmp:Bool = unsafe{ rApiSfcutsClassSaveBitmapToFile(objPtr,left,top,width,height,bitmap.objPtr,str, RgfImgFormat.e2Num(format)) }
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return tmp
    }
    /**
    *  @brief 保存 位图内容 到文件中
    *  @param rect   矩形
    *  @param bitmap 位图
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:RgfRect,bitmap:Bitmap,uri:String, format:RgfImgFormat):Bool{
        return saveImgToFile(
            rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            bitmap,uri,format
        )
    }
    /**
    *  @brief 保存 位图内容 到文件中
    *  @param rect   浮点矩形
    *  @param bitmap 位图
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:RgfFRect,bitmap:Bitmap,uri:String, format:RgfImgFormat):Bool{
        return saveImgToFile(
            Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            bitmap,uri,format
        )
    }
    /**
    *  @brief 保存 图层内容 到文件中
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @param layer  图层
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(left:Int32, top:Int32, width:Int32, height:Int32,layer:Layer,uri:String, format:RgfImgFormat):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        let tmp:Bool = unsafe{ rApiSfcutsClassSaveLayerToFile(objPtr,left,top,width,height,layer.objPtr,str, RgfImgFormat.e2Num(format)) }
        unsafe{
            rApiReleaseWcharStr(str)
        }
        return tmp
    }
    /**
    *  @brief 保存 图层内容 到文件中
    *  @param rect   矩形
    *  @param layer  图层
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:RgfRect,layer:Layer,uri:String, format:RgfImgFormat):Bool{
        return saveImgToFile(
            rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            layer,uri,format
        )
    }
    /**
    *  @brief 保存 图层内容 到文件中
    *  @param rect   浮点矩形
    *  @param layer  图层
    *  @param uri    路径
    *  @param format 格式
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToFile(rect:RgfFRect,layer:Layer,uri:String, format:RgfImgFormat):Bool{
        return saveImgToFile(
            Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            layer,uri,format
        )
    }
    /**
    *  @brief 保存 位图内容 到内存位图中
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
    public func saveImgToMember(ref:MemBitmap,left:Int32, top:Int32, width:Int32, height:Int32,bitmap:Bitmap):Bool{
        if(!isValid() || !bitmap.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp = unsafe{ rApiSfcutsClassSaveBitmapToMemory(objPtr,left,top,width,height,bitmap.objPtr) }
        if(tmp.isNotNull()){
            ref.release()
            ref.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    /**
    *  @brief 保存 位图内容 到内存位图中
    *  @param ref    内存位图
    *  @param rect   矩形
    *  @param bitmap 位图
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:RgfRect,bitmap:Bitmap):Bool{
        return saveImgToMember(
            ref,rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            bitmap
        )
    }
    /**
    *  @brief 保存 位图内容 到内存位图中
    *  @param ref    内存位图
    *  @param rect   浮点矩形
    *  @param bitmap 位图
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:RgfFRect,bitmap:Bitmap):Bool{
        return saveImgToMember(
            ref,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            bitmap
        )
    }
    /**
    *  @brief 保存 图层内容 到内存位图中
    *  @param ref    内存位图
    *  @param left   左边
    *  @param top    顶边
    *  @param width  宽度
    *  @param height 高度
    *  @param layer  图层
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,left:Int32, top:Int32, width:Int32, height:Int32,layer:Layer):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp = unsafe{ rApiSfcutsClassSaveLayerToMemory(objPtr,left,top,width,height,layer.objPtr) }
        if(tmp.isNotNull()){
            ref.release()
            ref.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    /**
    *  @brief 保存 图层内容 到内存位图中
    *  @param ref    内存位图
    *  @param rect   矩形
    *  @param layer  图层
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:RgfRect,layer:Layer):Bool{
        return saveImgToMember(
            ref,rect.left,rect.top,rect.right - rect.left, rect.bottom - rect.top,
            layer
        )
    }
    /**
    *  @brief 保存 图层内容 到内存位图中
    *  @param ref    内存位图
    *  @param rect   浮点矩形
    *  @param layer  图层
    *  @return 是否成功
    *  @exception 若请求时底层对象未创建，则抛出异常
    *  @note (会阻塞渲染)
    */
    public func saveImgToMember(ref:MemBitmap,rect:RgfFRect,layer:Layer):Bool{
        return saveImgToMember(
            ref,Int32(rect.left),Int32(rect.top),Int32(rect.right - rect.left), Int32(rect.bottom - rect.top),
            layer
        )
    }





    // 创建纯色画刷
    public func createSolidColorBrush(r:Float32 , g:Float32, b:Float32, a:Float32, width:Float32):SolidColorBrush{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return SolidColorBrush(unsafe{ rApiDctClassCreateSolidColorBrush(objPtr,r,g,b,a,width) })
    }
    public func createSolidColorBrush(color:RgfFColor, width:Float32):SolidColorBrush{
        return createSolidColorBrush(color.r,color.g,color.b,color.a,width)
    }
    public func createSolidColorBrush(ref:SolidColorBrush,r:Float32 , g:Float32, b:Float32, a:Float32, width:Float32):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateSolidColorBrush(objPtr,r,g,b,a,width) }
    }
    public func createSolidColorBrush(ref:SolidColorBrush,color:RgfFColor, width:Float32):Unit{
        createSolidColorBrush(ref,color.r,color.g,color.b,color.a,width)
    }
    // 创建线性渐变画刷
    public func createLinearGradientBrush (
        startColor:RgfFColor, 
        endColor:RgfFColor, 
        startPoint:RgfFPoint, 
        endPoint:RgfFPoint,
        midPctColor!:Array<RgfPctColor> = Array<RgfPctColor>(),
        useGammaCorrection!:Bool = false
    ):LinearGradientBrush{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(midPctColor.size > 0){
            let len = midPctColor.size
            let colorArray:CPointer<RgfColorF> = unsafe{ LibC.malloc<RgfColorF>(count:len) } 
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
                CPointer<RgfColorF>(),
                CPointer<Float32>(),
                0,
                useGammaCorrection
            ) })
        }
    }
    public func createLinearGradientBrush (
        ref:LinearGradientBrush,
        startColor:RgfFColor, 
        endColor:RgfFColor, 
        startPoint:RgfFPoint, 
        endPoint:RgfFPoint,
        midPctColor!:Array<RgfPctColor> = Array<RgfPctColor>(),
        useGammaCorrection!:Bool = false
    ):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(midPctColor.size > 0){
            let len = midPctColor.size
            let colorArray:CPointer<RgfColorF> = unsafe{ LibC.malloc<RgfColorF>(count:len) } 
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
                CPointer<RgfColorF>(),
                CPointer<Float32>(),
                0,
                useGammaCorrection
            ) }
        }
    }
    // 创建位图画刷
    public func createBitmapBrush (img:Image):BitmapBrush{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(img.objType == RgfSfcSubObjType.Bitmap){
            return BitmapBrush(unsafe{ rApiDctClassCreateBitmapBrush(objPtr,img.objPtr) })
        }else if(img.objType == RgfSfcSubObjType.Layer){
            return BitmapBrush(unsafe{ rApiDctClassCreateBitmapBrushLay(objPtr,img.objPtr) })
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    public func createBitmapBrush (ref:BitmapBrush,img:Image):Unit{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(img.objType == RgfSfcSubObjType.Bitmap){
            ref.objPtr = unsafe{ rApiDctClassCreateBitmapBrush(objPtr,img.objPtr) }
            return
        }else if(img.objType == RgfSfcSubObjType.Layer){
            ref.objPtr = unsafe{ rApiDctClassCreateBitmapBrushLay(objPtr,img.objPtr) }
            return
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    // 创建线段风格
    public func createStrokeStyle(
        startCap!:RgfCapStyle = RgfCapStyle.Flat,
        endCap!:RgfCapStyle = RgfCapStyle.Flat,
        dashCap!:RgfCapStyle = RgfCapStyle.Flat,
        lineJoin!:RgfLineJoin = RgfLineJoin.Miter,
        miterLimit!:Float32 = 1.0,
        dashStyle!:RgfDashStyle = RgfDashStyle.Solid,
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
                    RgfCapStyle.e2Num(startCap),
                    RgfCapStyle.e2Num(endCap),
                    RgfCapStyle.e2Num(dashCap),
                    RgfLineJoin.e2Num(lineJoin),
                    miterLimit,
                    RgfDashStyle.e2Num(RgfDashStyle.Custom),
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
                    RgfCapStyle.e2Num(startCap),
                    RgfCapStyle.e2Num(endCap),
                    RgfCapStyle.e2Num(dashCap),
                    RgfLineJoin.e2Num(lineJoin),
                    miterLimit,
                    RgfDashStyle.e2Num(dashStyle),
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
        startCap!:RgfCapStyle = RgfCapStyle.Flat,
        endCap!:RgfCapStyle = RgfCapStyle.Flat,
        dashCap!:RgfCapStyle = RgfCapStyle.Flat,
        lineJoin!:RgfLineJoin = RgfLineJoin.Miter,
        miterLimit!:Float32 = 1.0,
        dashStyle!:RgfDashStyle = RgfDashStyle.Solid,
        dashOffset!:Float32 = 0.0,
        dashes!:Array<Float32> = Array<Float32>()// inout VArray<Float32, $*>
    ):Unit{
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
                    RgfCapStyle.e2Num(startCap),
                    RgfCapStyle.e2Num(endCap),
                    RgfCapStyle.e2Num(dashCap),
                    RgfLineJoin.e2Num(lineJoin),
                    miterLimit,
                    RgfDashStyle.e2Num(RgfDashStyle.Custom),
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
                    RgfCapStyle.e2Num(startCap),
                    RgfCapStyle.e2Num(endCap),
                    RgfCapStyle.e2Num(dashCap),
                    RgfLineJoin.e2Num(lineJoin),
                    miterLimit,
                    RgfDashStyle.e2Num(dashStyle),
                    dashOffset,
                    CPointer<Float32>(),
                    0,
                ) }
            /*无需置入空数据，前面释放自动清空
            ref.dashesArray = CPointer<Float32>()
            ref.dashesArraySize = 0*/
        }
    }
    // 创建位图
    public func createBitmap(width:Int32, height:Int32):Bitmap{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Bitmap(unsafe{ rApiDctClassCreateBitmap(objPtr,width,height) })
    }
    public func createBitmap(size:RgfSize):Bitmap{
        return createBitmap(size.width,size.height)
    }
    public func createBitmap(ref:Bitmap,width:Int32, height:Int32):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release();
        ref.objPtr = unsafe{ rApiDctClassCreateBitmap(objPtr,width,height) }
    }
    public func createBitmap(ref:Bitmap,size:RgfSize):Unit{
        return createBitmap(ref,size.width,size.height)
    }
    // 创建位图(从文件)
    public func createBitmapFromFile(uri:String):Bitmap{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let uriPtr:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        let tmp:Bitmap = Bitmap(unsafe{ rApiDctClassCreateBitmapFromFile(objPtr,uriPtr) })
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
        return tmp;
    }
    public func createBitmapFromFile(ref:Bitmap,uri:String):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        let uriPtr:LPWSTR = unsafe{ rgfStrToWcharStr(uri) }
        ref.objPtr = unsafe{ rApiDctClassCreateBitmapFromFile(objPtr,uriPtr) }
        unsafe{
            rApiReleaseWcharStr(uriPtr)
        }
    }
    public func createBitmapFromMemory (pMemBmp:MemBitmap):Bitmap{
        if(!isValid() || !pMemBmp.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp:Bitmap = Bitmap(unsafe{ rApiDctClassCreateBitmapFromMemory(objPtr,pMemBmp.objPtr) })
        return tmp;
    }
    public func createBitmapFromMemory (ref:Bitmap,pMemBmp:MemBitmap):Unit{
        if(!isValid() || !pMemBmp.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateBitmapFromMemory(objPtr,pMemBmp.objPtr) }
    }
    // 创建路径
    public func createPath():Path{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Path(unsafe{ rApiDctClassCreatePath(objPtr) })
    }
    public func createPath(ref:Path):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreatePath(objPtr) }
    }
    // 创建图层
    public func createLayer (width:Int32, height:Int32):Layer{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Layer(unsafe{ rApiDctClassCreateLayer(objPtr,width,height) })
    }
    public func createLayer (size:RgfSize):Layer{
        return createLayer(size.width,size.height) 
    }
    public func createLayer (ref:Layer,width:Int32, height:Int32):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateLayer(objPtr,width,height) }
    }
    public func createLayer (ref:Layer,size:RgfSize):Unit{
        createLayer(ref,size.width,size.height) 
    }
    // 重置图层尺寸
    public func resetLayerSize (layer:Layer,width:Int32, height:Int32, copyBitmap!:Bool = true):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let tmp:RgfLayer = unsafe{ rApiDctClassReSetLayerSize(objPtr,layer.objPtr,width,height,copyBitmap) }
        if(tmp.isNotNull()){
            layer.objPtr = tmp
            return true
        }else{
            return false
        }
    }
    public func resetLayerSize (layer:Layer,size:RgfSize, copyBitmap!:Bool = true):Bool{
        return resetLayerSize(layer,size.width,size.height,copyBitmap:copyBitmap)
    }
    // 创建文本核心
    public func createTextCore(gamma!:Float32 = 1.8,enhancedContrast!:Float32 = 0.5,clearTypeLevel!:Float32 = 0.5,renderingMode!:RgfTxtRenderingMode = RgfTxtRenderingMode.Default):TextCore{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return TextCore(unsafe{ rApiDctClassCreateTextCore(objPtr,gamma,enhancedContrast,clearTypeLevel,RgfTxtRenderingMode.e2Num(renderingMode)) })
    }
    public func createTextCore(ref:TextCore,gamma!:Float32 = 1.8,enhancedContrast!:Float32 = 0.5,clearTypeLevel!:Float32 = 0.5,renderingMode!:RgfTxtRenderingMode = RgfTxtRenderingMode.Default):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        ref.objPtr = unsafe{ rApiDctClassCreateTextCore(objPtr,gamma,enhancedContrast,clearTypeLevel,RgfTxtRenderingMode.e2Num(renderingMode)) }
    }
    // 创建文本行内对象
    public func createTextInlineObject(x:Float32,y:Float32,width:Float32,height:Float32,img:Image):TextInlineObj{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(img.objType == RgfSfcSubObjType.Bitmap){
            return TextInlineObj(unsafe{ rApiDctClassCreateTextInlineObject(objPtr,x,y,width,height,img.objPtr) })
        }else if(img.objType == RgfSfcSubObjType.Layer){
            return TextInlineObj(unsafe{ rApiDctClassCreateTextInlineObjectLay(objPtr,x,y,width,height,img.objPtr) })
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    public func createTextInlineObject(rect:RgfFRect, img:Image):TextInlineObj{
        return createTextInlineObject(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            img
        )
    }
    public func createTextInlineObject(rect:RgfRect, img:Image):TextInlineObj{
        return createTextInlineObject(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            img
        )
    }
    public func createTextInlineObject(ref:TextInlineObj,x:Float32,y:Float32,width:Float32,height:Float32,img:Image):Unit{
        if(!isValid() || !img.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        if(img.objType == RgfSfcSubObjType.Bitmap){
            ref.objPtr = unsafe{ rApiDctClassCreateTextInlineObject(objPtr,x,y,width,height,img.objPtr) }
            return
        }else if(img.objType == RgfSfcSubObjType.Layer){
            ref.objPtr = unsafe{ rApiDctClassCreateTextInlineObjectLay(objPtr,x,y,width,height,img.objPtr) }
            return
        }
        throw Exception(rgfErrorCpluapluaObjNotExist)
    }
    public func createTextInlineObject(ref:TextInlineObj,rect:RgfFRect, img:Image):Unit{
        createTextInlineObject(
            ref,
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            img
        )
    }
    public func createTextInlineObject(ref:TextInlineObj,rect:RgfRect, img:Image):Unit{
        createTextInlineObject(
            ref,
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            img
        )
    }
    // 创建文本格式
    public func createTextFormat(size:Float32,familyName!:String = "",locale!:String = "",weight!:RgfTxtFontWeight = RgfTxtFontWeight.Normal,style!:RgfTxtFontStyle = RgfTxtFontStyle.Normal,stretch!:RgfTxtFontStretch = RgfTxtFontStretch.Normal):TextFormat{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let fName:LPWSTR = unsafe{ rgfStrToWcharStr(familyName) }
        let locName:LPWSTR = unsafe{ rgfStrToWcharStr(locale) }
        let tmp:TextFormat = TextFormat(unsafe{ 
            rApiDctClassCreateTextFormat(
                objPtr,
                fName,
                CPointer<Unit>(),
                RgfTxtFontWeight.e2Num(weight),
                RgfTxtFontStyle.e2Num(style),
                RgfTxtFontStretch.e2Num(stretch),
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
    public func createTextFormat(ref:TextFormat,size:Float32,familyName!:String = "",locale!:String = "",weight!:RgfTxtFontWeight = RgfTxtFontWeight.Normal,style!:RgfTxtFontStyle = RgfTxtFontStyle.Normal,stretch!:RgfTxtFontStretch = RgfTxtFontStretch.Normal):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        let fName:LPWSTR = unsafe{ rgfStrToWcharStr(familyName) }
        let locName:LPWSTR = unsafe{ rgfStrToWcharStr(locale) }
        ref.objPtr = unsafe{ 
            rApiDctClassCreateTextFormat(
                objPtr,
                fName,
                CPointer<Unit>(),
                RgfTxtFontWeight.e2Num(weight),
                RgfTxtFontStyle.e2Num(style),
                RgfTxtFontStretch.e2Num(stretch),
                size,
                locName
            )
        }
        unsafe{
            rApiReleaseWcharStr(fName)
            rApiReleaseWcharStr(locName)
        }
    }
    // 创建文本布局
    public func createTextLayout(string:String,format:TextFormat,maxWidth:Float32,maxHeight:Float32):TextLayout{
        if(!isValid() || !format.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        let str:LPWSTR = unsafe{ rgfStrToWcharStr(string) }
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
    public func createTextLayout(string:String,format:TextFormat,maxSize:RgfSize):TextLayout{
        return createTextLayout(string,format,Float32(maxSize.width),Float32(maxSize.height))
    }
    public func createTextLayout(ref:TextLayout,string:String,format:TextFormat,maxWidth:Float32,maxHeight:Float32):Unit{
        if(!isValid() || !format.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        ref.release()
        let str:LPWSTR = unsafe{ rgfStrToWcharStr(string) }
        ref.objPtr = unsafe{ 
            rApiDctClassCreateTextLayout(
                objPtr,str,rApiWcharslen(str),format.objPtr,maxWidth,maxHeight
            )
        }
        ref.initCall(string)
        unsafe{
            rApiReleaseWcharStr(str)
        }
    }
    public func createTextLayout(ref:TextLayout,string:String,format:TextFormat,maxSize:RgfSize):Unit{
        createTextLayout(ref,string,format,Float32(maxSize.width),Float32(maxSize.height))
    }
}
public open class RgfRenderer <: RgfRendererCore{  }