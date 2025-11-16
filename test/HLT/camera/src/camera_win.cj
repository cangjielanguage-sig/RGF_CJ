package rgfTest
import rgf.rgf_core.*
import rgf.rgf_camera.*

public open class CameraWin <: WinBase{
    let bmp:Bitmap = Bitmap()
    // 摄像头所在的线程会不断通过此函数刷新位图内部的数据
    func updateFrame(frame:FrameData,w:UInt32,h:UInt32){
        if(isRenderingAllowed()){
            surface.refreshBitmap(bmp/*有效的位图对象*/,frame.data/*帧数据*/,w * 4/*帧行字节数 BGRA 所以 * 4*/,w,h)
            draw()
        }
    }

    // ---- 以下为事件方法

    // 窗口已创建完成
    public override open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        show(true)
    }

    public open func createDeviceResources():Bool{ 
        surface.createBitmap(bmp,640,480)
        return true; 
    }

    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
        if(bmp.isValid()){
            surface.drawBitmap(bmp.getRect(),bmp)
        }
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        bmp.release()
        return true
    }
}