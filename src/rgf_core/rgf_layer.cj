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

public open class Layer <: Image & IDrawContent{
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.Layer)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,RgfSfcSubObjType.Layer)
    }
    public override open func toString():String{
        // 未被单独列举释放的子类需要覆盖 toString 以满足类型输出
        let builder:StringBuilder = StringBuilder();
        builder.append("\"OBJ\":{\"ptr\":");
        builder.append(objPtr.toUIntNative());
        builder.append(",\"type\":\"Layer\"}");
        return builder.toString()
    }

    public override func getWidth ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiLayClassGetWidth(objPtr) }
    }
    public override func getHeight ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiLayClassGetHeight(objPtr) }
    }
    public override func getDpiX ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiLayClassGetDpiX(objPtr) }
    }
    public override func getDpiY ():Float32{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiLayClassGetDpiY(objPtr) }
    }

    public func draw(callback:()->Unit):Bool{
        if(beginDraw()){
            callback()
            endDraw()
        }else{
            false
        }
    }
    public func beginDraw():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassBeginDraw(objPtr) }
    }
    public func endDraw():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassEndDraw(objPtr) }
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
        var tmp:Bool = false
        if(mask.objType == RgfSfcSubObjType.Bitmap){
            tmp = unsafe{ rApiDttClassFillOpacityMaskBmp (
                objPtr,
                destX,destY,destWidth,destHeight,
                mask.objPtr,brush.objPtr,
                srcX,srcY,srcWidth,srcHeight
            ) }
        }else if(mask.objType == RgfSfcSubObjType.Layer){
            tmp = unsafe{ rApiDttClassFillOpacityMaskLay (
                objPtr,
                destX,destY,destWidth,destHeight,
                mask.objPtr,brush.objPtr,
                srcX,srcY,srcWidth,srcHeight
            ) }
        }
        return tmp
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
    public func setTransform(transform:Matrix):Unit{
        if(!isValid() || !transform.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetTransform(objPtr,transform.objPtr) }
    }
    public func getTransform(transform:Matrix):Unit{
        if(!isValid() || !transform.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassGetTransform(objPtr,transform.objPtr) }
    }
    public func setAntialiasMode(antialias:RgfAntialiasMode):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetAntialiasMode(objPtr,UInt32(RgfAntialiasMode.e2Num(antialias))) }
    }
    public func getAntialiasMode():RgfAntialiasMode{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return RgfAntialiasMode.num2e( UInt8(unsafe{ rApiDttClassGetAntialiasMode(objPtr) }) )
    }
}