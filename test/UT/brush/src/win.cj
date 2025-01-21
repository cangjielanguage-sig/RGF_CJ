package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class RgfWinTest <: RgfBase{
    private let brush:SolidColorBrush = SolidColorBrush()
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
        // 创建一个纯色画刷
        rgfRenderer.createSolidColorBrush(brush,RgfFColor(),1.0)
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:RgfRect):Unit{
        rgfRenderer.clear(1.0,1.0,1.0,1.0)
        // 获取渲染表面矩形
        var rect:RgfRect = rgfRenderer.getRect()
        rect = RgfRect(
            rect.left + 10,
            rect.top + 10,
            rect.right - 10,
            rect.bottom - 10
        )
        // 绘制白色矩形
        rgfRenderer.fillRectangle(rect,brush)
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        // 创建的画刷需要销毁
        brush.release()
        return true
    }
}