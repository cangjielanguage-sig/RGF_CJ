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

public type RgfHdc = UIntNative
public open class RgfBindRenderer <: RgfRendererCore {
    private var reCreate = false
    public init(){
        super(CPointer<Unit>(),RgfSfcSubObjType.BindRenderer)
    }
    public open func bind(context:RgfContext, hdc:RgfHdc, width:Int32, height:Int32, sdog!:RgfSubstrate,dpiX!:Float32, dpiY!:Float32):Bool{
        if(isValid()){ return true }
        this.objPtr = unsafe { 
            rApiBSfcClassCreate (
                HDC(rgfUll2Ptr(hdc)),
                width , height ,
                dpiX , dpiY , 
                match(sdog){
                    case RgfSubstrate.Direct2D => 0
                    case _ => 1
                }
            )
        }
        var retv:Bool = unsafe { rApiSfccorClassGlobalInheritance(this.objPtr, context.ctxtPtr) }
        retv = retv && unsafe { rApiSfccorClassCreateDeviceIndependentResources_(this.objPtr) }
        retv = retv && unsafe { rApiSfccorClassCreateDeviceResources_(this.objPtr) }
        retv = retv && createDeviceResources()
        if(!retv){
            release()
            return false
        }else{
            return true
        }
    }
    public open func bind(context:RgfContext, hdc:RgfHdc, size:RgfSize, sdog!:RgfSubstrate,dpiX!:Float32, dpiY!:Float32):Bool{
        return bind(context,hdc,size.width,size.height,sdog:sdog,dpiX:dpiX,dpiY:dpiY)
    }
    public override open func release():Bool{
        //super.release()
        var retv:Bool = false
        if(isValid()){
            retv = destroyDeviceResources()
            retv = retv && unsafe { rApiSfccorClassDestroyDeviceResources_(this.objPtr) }
            retv = retv && unsafe { rApiSfccorClassDestroyDeviceIndependentResources_(this.objPtr) }
            // 释放对象
            if(retv && unsafe { rApiBSfcClassRelease(objPtr) }){
                objPtr = CPointer<Unit>()
            }
        }
        return retv
    }
    public open func reset (width:Int32 , height:Int32):Bool{
        if(isValid()){
            unsafe{ rApiDttClasslockDangerous(this.objPtr) }
            let retv:Bool = unsafe{ rApiSfccorClassReSetSurfaceSize(this.objPtr,width,height) }
            unsafe{ rApiDttClassUnlockDangerous(this.objPtr) }
            return retv
        }
        throw Exception(rgfErrorWinUncreated)
    }
    public open func reset (size:RgfSize):Bool{
        return reset(size.width,size.height)
    }
    public open func draw (wRect:Option<RgfRect>):Bool{
        if (isValid()) {
            let rect:RgfRect = wRect ?? getRect()
            if(rect.right - rect.left > 0 && rect.bottom - rect.top > 0 && super.beginDraw()){
				if (reCreate) {
					reCreate = false;
					/*这里进行自己内容的创建*/
					createDeviceResources();
				}
				onPaint(rect);//调用虚函数
				if (!super.endDraw()) {
					/*此处先释放自己创建的内容*/
					destroyDeviceResources();
					unsafe { rApiSfccorClassCreateDeviceResources_(this.objPtr) }
					reCreate = true;
				}
				// 解共享渲染锁
				unsafe{ rApiDttClassUnlockRender(this.objPtr) }
                return true
			}
            return false
		}
        throw Exception(rgfErrorWinUncreated)
    }
    public open func blend (destX:Int32 ,destY:Int32 ,destW:Int32 ,destH:Int32 ,srcX:Int32 ,srcY:Int32 ,srcW:Int32 ,srcH:Int32 , alpha!:Float32 ):Bool{
        if (isValid()) {
            return unsafe{ rApiSfccorClassBlendDraw(this.objPtr,destX,destY,destW,destH,srcX,srcY,srcW,srcH,alpha) }
        }
        throw Exception(rgfErrorWinUncreated)
    }
    public open func blend (destRect:RgfRect, srcRect:RgfRect, alpha!:Float32 ):Bool{
        return blend(
            destRect.left,destRect.top,destRect.right - destRect.left,destRect.bottom-destRect.top,
            srcRect.left,srcRect.top,srcRect.right - srcRect.left,srcRect.bottom-srcRect.top,
            alpha:alpha
        )
    }
    public open func blend (destRect:RgfFRect, srcRect:RgfFRect, alpha!:Float32 ):Bool{
        return blend(
            Int32(destRect.left),Int32(destRect.top),Int32(destRect.right - destRect.left),Int32(destRect.bottom-destRect.top),
            Int32(srcRect.left),Int32(srcRect.top),Int32(srcRect.right - srcRect.left),Int32(srcRect.bottom-srcRect.top),
            alpha:alpha
        )
    }

    // ---- 以下为事件方法

    // 创建设备/渲染相关资源
    public open func createDeviceResources():Bool{ return true; }
    // 绘制窗口
    public open func onPaint(wRect:RgfRect):Unit{}
    // 销毁设备/渲染相关资源
    public open func destroyDeviceResources():Bool{ return true; }
}