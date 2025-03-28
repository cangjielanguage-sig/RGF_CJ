package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class RgfWinTest <: WinBase{
    private let bmp:Bitmap = Bitmap()
    public init (){
    }
    // 创建窗口
    public open func createWin(
        winCtxt:WinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		parent:RgfHwnd,
		dwExStyle:UInt32,
		dwStyle:UInt32,
		token:Context, 
		substrate!:Substrate,
        layered!:Bool
    ):RgfHwnd{
        return super.createWin(
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwExStyle,dwStyle,token,substrate:substrate,layered:layered,bgMod:BackGroundMod.CoverNotDraw,drawInterval:0
        ) 
    }

    // 创建设备/渲染相关资源
    public override open func createDeviceResources():Bool{
        // 从文件创建位图对象
        surface.createBitmapFromFile(bmp,"./res/test.png")
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
        surface.clear(1.0,1.0,1.0,1.0)
        // 获取渲染表面矩形
        let rect = surface.getRect()
        // 渲染位图
        surface.drawBitmap(
            Float32(rect.left + 10), Float32(rect.top + 10), Float32(rect.right - 20), Float32(rect.bottom - 20), bmp,
            0.0, 0.0, bmp.getWidth(), bmp.getHeight(),alpha:0.5
        )
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        // 创建的位图需要销毁
        bmp.release()
        return true
    }
}