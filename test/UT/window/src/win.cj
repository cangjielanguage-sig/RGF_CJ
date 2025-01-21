package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class RgfWinTest <: RgfBase{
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
        // 创建窗口
        return super.createWin(
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwExStyle,dwStyle,token,substrate:substrate,layered:layered,bgMod:RgfBackGroundMod.CoverNotDraw,drawInterval:0,
            paintCallBack: Option<(RgfRect) -> Unit>.None,
            cDevResCallBack: Option<() -> Bool>.None,
            dDevResCallBack: Option<() -> Bool>.None,
            safeReleaseCallBack: Option<() -> Unit>.None
        ) 
    }


    // ---- 以下为事件方法

    // 在事件方法中，所有涉及入参的尺寸定位信息，都关于渲染表面
    // (渲染普通窗口组件时，为客户区左上角；渲染分层透明窗口时，为窗口区左上角)
    // (尺寸始终为渲染区的尺寸)

    // 窗口已创建完成
    public override open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        println("created")
        show(true)
    }
    // 窗口主过程函数
    public override open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
        return super.wndProc(hwnd,uMsg,wParam,lParam);
    }

    // 创建之前
    public override open func beforeCreate():Unit{
        println("beforeCreate")
    }
    // 窗口渲染表面已创建
    public override open func rendererCreated(cSfc:RgfRenderer):Unit{
        println("rendererCreated")
    }
    // 创建设备/渲染相关资源
    public override open func createDeviceResources():Bool{
        println("createDeviceResources")
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:RgfRect):Unit{
        // 绘制白色窗口
        rgfRenderer.clear(1.0,1.0,1.0,1.0)
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        println("destroyDeviceResources")
        return true
    }
    // 窗口渲染表面将释放
    public override open func rendererDestroyed():Unit{
        println("rendererDestroyed")
    }
    // 窗口销毁之前
    public override open func beforeDestroy():Unit{
        println("beforeDestroy")
    }
    // 窗口已销毁
    public override open func destroyed():Unit{
        println("destroyed")
    }
}