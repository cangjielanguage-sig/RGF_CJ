package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class rwTest <: WinBase{
    private let brh:SolidColorBrush = SolidColorBrush()
    private let layer:Layer = Layer()
    private let layer2:Layer = Layer()
    private let ss:StrokeStyle = StrokeStyle()
    private var sub:Substrate = Substrate.Direct2D
    public init (){
    }

    // 创建窗口
    public open func createWin(
        winCtxt:WinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		parent:RgfHwnd,
		dwExStyle:UInt32,
		dwStyle:UInt32,
		substrate!:Substrate,
        layered!:Bool
    ):RgfHwnd{
        sub = substrate
        // 创建窗口
        return super.createWin(
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwStyle,dwExStyle:dwExStyle,substrate:substrate,layered:layered,bgMod:BackGroundMod.CoverNotDraw/*,interval:10*/
        ) 
    }


    // ---- 以下为事件方法

    // 在事件方法中，所有涉及入参的尺寸定位信息，都关于渲染表面
    // (渲染普通窗口组件时，为客户区左上角；渲染分层透明窗口时，为窗口区左上角)
    // (尺寸始终为渲染区的尺寸)

    // 窗口已创建完成
    public override open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        destroyWin()
    }
    // 窗口主过程函数
    public override open func wndProc(hwnd:RgfHwnd, uMsg:UInt32, wParam:UInt64, lParam:Int64):Int64{
        return super.wndProc(hwnd,uMsg,wParam,lParam);
    }

    // 创建之前
    public override open func beforeCreate():Unit{
    }
    // 窗口渲染表面已创建
    public override open func rendererCreated(cSfc:Surface):Unit{
        cSfc.setAntialias(Antialias.Unused)
    }
    // 创建设备/渲染相关资源
    public override open func createDeviceResources():Bool{
        surface.createLayer(layer,3, 3)
                .createSolidColorBrush(brh,Color(0.0,0.0,0.0),1.0)
                .createStrokeStyle(ss)
        
        layer.setAntialias(Antialias.Unused)

        // 绘制并保存一个 3 * 3 矩形
        layer.draw(){=>
            layer.drawRectangle(FRect(0.0,0.0,2.0,2.0),brh,strokeStyle:ss)
        }
        surface.saveImgToFile(Rect(0,0,3,3),layer,
        match(sub){
            case Substrate.Direct2D => "./d2d.png"
            case Substrate.GdiPlus => "./gdi.png"
            case Substrate.Pure => ""
        }
        ,ImgFormat.Png)

        // 绘制并保存一个 3 * 3 内直线
        layer.release()
        surface.createLayer(layer,5, 5)
        layer.setAntialias(Antialias.Unused)
        layer.draw(){=>
            layer.drawLine(2.0,2.0,3.0,3.0,brh,strokeStyle:ss)
        }
        surface.saveImgToFile(Rect(0,0,5,5),layer,
        match(sub){
            case Substrate.Direct2D => "./d2d_l.png"
            case Substrate.GdiPlus => "./gdi_l.png"
            case Substrate.Pure => ""
        }
        ,ImgFormat.Png)
        

        surface.createLayer(layer2,5, 5)
        layer2.draw(){=>
            layer2.pushLayer(FRect(0.0,0.0,5.0,5.0),layer)
        }
        surface.saveImgToFile(Rect(0,0,5,5),layer2,
        match(sub){
            case Substrate.Direct2D => "./d2d_l_push.png"
            case Substrate.GdiPlus => "./gdi_l_push.png"
            case Substrate.Pure => ""
        }
        ,ImgFormat.Png)
        
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        layer.release();
        layer2.release()
        return true
    }
    // 窗口渲染表面将释放
    public override open func rendererDestroy():Unit{
        println("rendererDestroy")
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