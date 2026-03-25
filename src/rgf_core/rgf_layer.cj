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
*  @brief 图层
*  @note 设备相关资源
*/
public open class Layer <: Image & IDraw{
    /**
    *  @brief 创建空图层实例
    */
    public init(){
        super(CPointer<Unit>(),SfcSubObjType.Layer)
    }
    internal init(oPtr:CPointer<Unit>){
        super(oPtr,SfcSubObjType.Layer)
    }
    /**
    *  @brief 转文本
    *  @return 格式化文本对象
    *  本方法将内部内容转换为格式化字符串
    */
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




    public override func beginDraw():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassBeginDraw(objPtr) }
    }
    public override func endDraw():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassEndDraw(objPtr) }
    }
    public override func clear(r:Float32,g:Float32,b:Float32,a:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassClear(objPtr,r,g,b,a) }
    }
    public override func clear(rgba:Color):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ rApiDttClassClear(objPtr,rgba.r,rgba.g,rgba.b,rgba.a) }
    }
    @When[!debug]
    public override func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawLine (objPtr,x1,y1,x2,y2,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public override func drawLine (pos1:FPoint, pos2:FPoint, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawLine(
            pos1.x,pos1.y,
            pos2.x,pos2.y,
            brush,strokeStyle:strokeStyle
        )
    }
    public override func drawLine (pos1:Point, pos2:Point, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawLine(
            Float32(pos1.x),Float32(pos1.y),
            Float32(pos2.x),Float32(pos2.y),
            brush,strokeStyle:strokeStyle
        )
    }
    @When[!debug]
    public override func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawRectangle (objPtr,x,y,width,height,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public override func drawRectangle (rect:FRect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public override func drawRectangle (rect:Rect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush,
            strokeStyle:strokeStyle
        )
    }
    @When[!debug]
    public override func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawEllipseHW (objPtr,x,y,width,height,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public override func drawEllipse (rect:FRect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipse(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public override func drawEllipse (rect:Rect, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipse(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush,
            strokeStyle:strokeStyle
        )
    }
    @When[!debug]
    public override func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawEllipseR (objPtr,x,y,xRadius,yRadius,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public override func drawEllipseRadius (point:FPoint, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipseRadius(point.x,point.y,xRadius,yRadius,brush,strokeStyle:strokeStyle)
    }
    public override func drawEllipseRadius (point:Point, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawEllipseRadius(Float32(point.x),Float32(point.y),xRadius,yRadius,brush,strokeStyle:strokeStyle)
    }
    @When[!debug]
    public override func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    public override func drawRoundedRectangle (rect:FRect, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRoundedRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            xRadius,yRadius,
            brush,
            strokeStyle:strokeStyle
        )
    }
    public override func drawRoundedRectangle (rect:Rect, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        return drawRoundedRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            xRadius,yRadius,
            brush,
            strokeStyle:strokeStyle
        )
    }
    @When[!debug]
    public override func drawPath (path:Path, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !path.isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawPath (objPtr,
                path.objPtr,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[!debug]
    public override func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRectangle (objPtr,x,y,width,height,
                brush.objPtr
            ) 
        }
    }
    public override func fillRectangle (rect:FRect, brush:Brush):Bool{
        return fillRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush
        )
    }
    public override func fillRectangle (rect:Rect, brush:Brush):Bool{
        return fillRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush
        )
    }
    @When[!debug]
    public override func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillEllipseHW (objPtr,x,y,width,height,
                brush.objPtr
            ) 
        }
    }
    public override func fillEllipse (rect:FRect, brush:Brush):Bool{
        return fillEllipse(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            brush
        )
    }
    public override func fillEllipse (rect:Rect, brush:Brush):Bool{
        return fillEllipse(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            brush
        )
    }
    @When[!debug]
    public override func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillEllipseR (objPtr,x,y,xRadius,yRadius,
                brush.objPtr
            ) 
        }
    }
    public override func fillEllipseRadius (point:FPoint, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillEllipseRadius(point.x,point.y,xRadius,yRadius,brush)
    }
    public override func fillEllipseRadius (point:Point, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillEllipseRadius(Float32(point.x),Float32(point.y),xRadius,yRadius,brush)
    }
    @When[!debug]
    public override func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                brush.objPtr
            ) 
        }
    }
    public override func fillRoundedRectangle (rect:FRect, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillRoundedRectangle(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            xRadius,yRadius,
            brush
        )
    }
    public override func fillRoundedRectangle (rect:Rect, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        return fillRoundedRectangle(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            xRadius,yRadius,
            brush
        )
    }
    @When[!debug]
    public override func fillPath (path:Path, brush:Brush):Bool{
        if(!isValid() || !path.isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillPath (objPtr,
                path.objPtr,
                brush.objPtr
            ) 
        }
    }
    @When[!debug]
    public override func fillOpacityMask (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, mask:Image, brush:Brush, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32):Bool{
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
    public override func fillOpacityMask (destRect:FRect, mask:Image, brush:Brush, srcRect:FRect):Bool{
        fillOpacityMask(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            mask,brush,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top
        )
    }
    public override func fillOpacityMask (destRect:Rect, mask:Image, brush:Brush, srcRect:Rect):Bool{
        fillOpacityMask(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            mask,brush,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top)
        )
    }
    public override func fillOpacityMask (rectDestSrc:FRect, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            mask,brush,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
        )
    }
    public override func fillOpacityMask (rectDestSrc:Rect, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            mask,brush,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
        )
    }
    public override func fillOpacityMask (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, heightDestSrc:Float32, mask:Image, brush:Brush):Bool{
        fillOpacityMask(
            xDestSrc,xDestSrc,widthDestSrc,heightDestSrc,
            mask,brush,
            xDestSrc,xDestSrc,widthDestSrc,heightDestSrc
        )
    }
    public override func fillRadialGradient (x:Float32, y:Float32, width:Float32, height:Float32,center:Color ,side:Color):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassFillRadialGradient (objPtr,x,y,width,height,center.toStruct(),side.toStruct()) 
        }
    }
    public override func fillRadialGradient (rect:FRect,center:Color ,side:Color):Bool{
        return fillRadialGradient(
            rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top,
            center,side
        )
    }
    public override func fillRadialGradient (rect:Rect,center:Color ,side:Color):Bool{
        return fillRadialGradient(
            Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top),
            center,side
        )
    }
    @When[!debug]
    public override func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, layer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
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
    public override func pushLayer (destRect:FRect, layer:Layer, srcRect:FRect, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            layer,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top,
            alpha:alpha
        )
    }
    public override func pushLayer (destRect:Rect, layer:Layer, srcRect:Rect, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            layer,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top),
            alpha:alpha
        )
    }
    public override func pushLayer (rectDestSrc:FRect, layer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            layer,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            alpha:alpha
        )
    }
    public override func pushLayer (rectDestSrc:Rect, layer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            layer,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            alpha:alpha
        )
    }
    public override func pushLayer (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, layer:Layer, alpha!:Float32 = 1.0):Bool{
        pushLayer(
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            layer,
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            alpha:alpha
        )
    }
    @When[!debug]
    public override func drawBitmap (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, bitmap:Bitmap, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
        if(!isValid() || !bitmap.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawBitmap (
                objPtr,destX,destY,destWidth,destHeight,bitmap.objPtr,srcX,srcY,srcWidth,srcHeight,alpha
            ) 
        }
    }
    public override func drawBitmap (destRect:FRect, bitmap:Bitmap, srcRect:FRect, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom - destRect.top,
            bitmap,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom - srcRect.top,
            alpha:alpha
        )
    }
    public override func drawBitmap (destRect:Rect, bitmap:Bitmap, srcRect:Rect, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            Float32(destRect.left),Float32(destRect.top),Float32(destRect.right - destRect.left),Float32(destRect.bottom - destRect.top),
            bitmap,
            Float32(srcRect.left),Float32(srcRect.top),Float32(srcRect.right - srcRect.left),Float32(srcRect.bottom - srcRect.top),
            alpha:alpha
        )
    }
    public override func drawBitmap (rectDestSrc:FRect, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            bitmap,
            rectDestSrc.left,rectDestSrc.top,rectDestSrc.right - rectDestSrc.left,rectDestSrc.bottom - rectDestSrc.top,
            alpha:alpha
        )
    }
    public override func drawBitmap (rectDestSrc:Rect, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            bitmap,
            Float32(rectDestSrc.left),Float32(rectDestSrc.top),Float32(rectDestSrc.right - rectDestSrc.left),Float32(rectDestSrc.bottom - rectDestSrc.top),
            alpha:alpha
        )
    }
    public override func drawBitmap (xDestSrc:Float32, yDestSrc:Float32, widthDestSrc:Float32, HeightDestSrc:Float32, bitmap:Bitmap, alpha!:Float32 = 1.0):Bool{
        drawBitmap(
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            bitmap,
            xDestSrc,xDestSrc,widthDestSrc,HeightDestSrc,
            alpha:alpha
        )
    }
    @When[!debug]
    public override func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,originX!:Float32 = 0.0,originY!:Float32 = 0.0):Bool{
        if(!isValid() || !pTcore.isValid() || !brush.isValid() || !dwTxtLy.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassDrawTexts (
                objPtr,pTcore.objPtr,brush.objPtr,dwTxtLy.objPtr,originX,originY
            ) 
        }
    }
    public override func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,origin:FPoint):Bool{
        drawTexts(pTcore,brush,dwTxtLy,originX:origin.x,originY:origin.y)
    }
    public override func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,origin:Point):Bool{
        drawTexts(pTcore,brush,dwTxtLy,originX:Float32(origin.x),originY:Float32(origin.y))
    }
    public override func setTransform(transform:Matrix):Unit{
        if(!isValid() || !transform.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetTransform(objPtr,transform.objPtr) }
    }
    public override func getTransform(transform:Matrix):Unit{
        if(!isValid() || !transform.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassGetTransform(objPtr,transform.objPtr) }
    }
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
    public override func setAntialias(antialias:Antialias):Unit{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        unsafe{ rApiDttClassSetAntialiasMode(objPtr,UInt32(Antialias.e2Num(antialias))) }
    }
    public override func getAntialias():Antialias{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return Antialias.num2e( UInt8(unsafe{ rApiDttClassGetAntialiasMode(objPtr) }) )
    }
    public mut prop antialias:Antialias{
        get(){
            getAntialias()
        }
        set(v){
            setAntialias(v)
        }
    }
    public override func setClip (x:Float32, y:Float32, width:Float32, height:Float32):Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassSetClip (objPtr,x,y,width,height) 
        }
    }
    public override func setClip (rect:FRect):Bool{
        setClip(rect.left,rect.top,rect.right - rect.left,rect.bottom - rect.top)
    }
    public override func setClip (rect:Rect):Bool{
        setClip(Float32(rect.left),Float32(rect.top),Float32(rect.right - rect.left),Float32(rect.bottom - rect.top))
    }
    public override func clearClip ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassClearClip (objPtr) 
        }
    }
    public override func haveClip ():Bool{
        if(!isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        return unsafe{ 
            rApiDttClassHaveClip (objPtr) 
        }
    }



    //
    // # 以下实现用于在 Debug 状态下进行归属检查 {
    //
    @When[debug]
    public func drawLine (x1:Float32, y1:Float32, x2:Float32, y2:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash || (strokeStyle.isSome() && strokeStyle.getOrThrow().creatorHash != this.creatorHash)){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawLine (objPtr,x1,y1,x2,y2,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[debug]
    public func drawRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash || (strokeStyle.isSome() && strokeStyle.getOrThrow().creatorHash != this.creatorHash)){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawRectangle (objPtr,x,y,width,height,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[debug]
    public func drawEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash || (strokeStyle.isSome() && strokeStyle.getOrThrow().creatorHash != this.creatorHash)){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawEllipseHW (objPtr,x,y,width,height,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[debug]
    public func drawEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash || (strokeStyle.isSome() && strokeStyle.getOrThrow().creatorHash != this.creatorHash)){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawEllipseR (objPtr,x,y,xRadius,yRadius,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[debug]
    public func drawRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash || (strokeStyle.isSome() && strokeStyle.getOrThrow().creatorHash != this.creatorHash)){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[debug]
    public func drawPath (path:Path, brush:Brush, strokeStyle!:Option<StrokeStyle> = Option<StrokeStyle>.None):Bool{
        if(!isValid() || !path.isValid() || !brush.isValid() || (strokeStyle.isSome() && !strokeStyle.getOrThrow().isValid())){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(path.creatorHash != this.creatorHash || brush.creatorHash != this.creatorHash || (strokeStyle.isSome() && strokeStyle.getOrThrow().creatorHash != this.creatorHash)){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawPath (objPtr,
                path.objPtr,
                brush.objPtr,
                if(strokeStyle.isNone()){ RgfStrokeStyle() }else{ strokeStyle.getOrThrow().objPtr } 
            ) 
        }
    }
    @When[debug]
    public func fillRectangle (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassFillRectangle (objPtr,x,y,width,height,
                brush.objPtr
            ) 
        }
    }
    @When[debug]
    public func fillEllipse (x:Float32, y:Float32, width:Float32, height:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassFillEllipseHW (objPtr,x,y,width,height,
                brush.objPtr
            ) 
        }
    }
    @When[debug]
    public func fillEllipseRadius (x:Float32, y:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassFillEllipseR (objPtr,x,y,xRadius,yRadius,
                brush.objPtr
            ) 
        }
    }
    @When[debug]
    public func fillRoundedRectangle (x:Float32, y:Float32, width:Float32, height:Float32, xRadius:Float32, yRadius:Float32, brush:Brush):Bool{
        if(!isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(brush.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassFillRoundedRectangle (objPtr,x,y,width,height,xRadius,yRadius,
                brush.objPtr
            ) 
        }
    }
    @When[debug]
    public func fillPath (path:Path, brush:Brush):Bool{
        if(!isValid() || !path.isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(path.creatorHash != this.creatorHash || brush.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassFillPath (objPtr,
                path.objPtr,
                brush.objPtr
            ) 
        }
    }
    @When[debug]
    public func fillOpacityMask (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, mask:Image, brush:Brush, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32):Bool{
        if(!isValid() || !mask.isValid() || !brush.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(mask.creatorHash != this.creatorHash || brush.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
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
    @When[debug]
    public func pushLayer (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, layer:Layer, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
        if(!isValid() || !layer.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(layer.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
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
    @When[debug]
    public func drawBitmap (destX:Float32, destY:Float32, destWidth:Float32, destHeight:Float32, bitmap:Bitmap, srcX:Float32, srcY:Float32, srcWidth:Float32, srcHeight:Float32, alpha!:Float32 = 1.0):Bool{
        if(!isValid() || !bitmap.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(bitmap.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawBitmap (
                objPtr,destX,destY,destWidth,destHeight,bitmap.objPtr,srcX,srcY,srcWidth,srcHeight,alpha
            ) 
        }
    }
    @When[debug]
    public func drawTexts(pTcore:TextCore,brush:Brush,dwTxtLy:TextLayout,originX!:Float32 = 0.0,originY!:Float32 = 0.0):Bool{
        if(!isValid() || !pTcore.isValid() || !brush.isValid() || !dwTxtLy.isValid()){ throw Exception(rgfErrorCpluapluaObjNotExist) }
        if(pTcore.creatorHash != this.creatorHash || brush.creatorHash != this.creatorHash || dwTxtLy.creatorHash != this.creatorHash){ throw Exception(rgfWrongAttribution) }
        return unsafe{ 
            rApiDttClassDrawTexts (
                objPtr,pTcore.objPtr,brush.objPtr,dwTxtLy.objPtr,originX,originY
            ) 
        }
    }
    //
    // # }
    //
}