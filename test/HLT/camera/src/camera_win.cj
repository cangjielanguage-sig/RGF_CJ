package rgfTest
import rgf.rgf_core.*
import rgf.rgf_camera.*

public open class CameraWin <: WinBase{
    let _bmp:Bitmap = Bitmap()
    var _size:?CameraSize = None
    // 摄像头所在的线程会不断通过此函数刷新位图内部的数据
    func updateFrame(frame:FrameData,size:CameraSize){
        if(_size.isNone()){ 
            _size = size;
            drawAsyn();
        }
        if(isRenderingAllowed() && _bmp.isValid()){
            surface.refreshBitmap(_bmp/*有效的位图对象*/,frame.data/*帧数据*/,size.width * 4/*帧行字节数 BGRA 所以 * 4*/,size.width,size.height)
            draw()
        }
    }

    // ---- 以下为事件方法

    // 窗口已创建完成
    public override open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        show(true)
    }

    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
        if(_bmp.isValid()){
            surface.drawBitmap(_bmp.getRect(),_bmp)
        }else if(let Some(size) <- _size){
            println("DRAW")
            surface.createBitmap(_bmp,Int32(size.width),Int32(size.height))
        }
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        _bmp.release()
        return true
    }
}