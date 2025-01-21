package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class RgfWinTest <: RgfBase{
    private let bmp:Bitmap = Bitmap()
    public init (){
    }
    // 创建窗口
    public open func createWin(
        winCtxt:RgfWinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		parent:RgfHwnd,
		dwExStyle:UInt32,
		dwStyle:UInt32,
		token:RgfContext, 
		substrate!:RgfSubstrate,
        layered!:Bool
    ):RgfHwnd{
        return super.createWin(
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwExStyle,dwStyle,token,substrate:substrate,layered:layered,bgMod:RgfBackGroundMod.CoverNotDraw,drawInterval:0,
            paintCallBack: Option<(RgfRect) -> Unit>.None,
            cDevResCallBack: Option<() -> Bool>.None,
            dDevResCallBack: Option<() -> Bool>.None,
            safeReleaseCallBack: Option<() -> Unit>.None
        ) 
    }

    // 创建设备/渲染相关资源
    public override open func createDeviceResources():Bool{
        // 从文件创建位图对象
        rgfRenderer.createBitmapFromFile(bmp,"./res/test.png")
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:RgfRect):Unit{
        rgfRenderer.clear(1.0,1.0,1.0,1.0)
        // 获取渲染表面矩形
        let rect = rgfRenderer.getRect()
        // 渲染位图
        rgfRenderer.drawBitmap(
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