package rgfTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

public open class RgfWinTest <: WinBase{
    private let brush:SolidColorBrush = SolidColorBrush()
    private var path:Path = Path()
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
        // 创建一个纯色画刷
        surface.createSolidColorBrush(brush,Color(),1.0)
        // 创建一个路径
        surface.createPath(path)
        // 顶部三角形路径
        path.beginFigure(100.0, 100.0)
        path.addLine(200.0, 200.0)
        path.addLine(10.0, 100.0)
        path.endFigure(FigureEnd.Closed)
        // 结束路径绘制
        path.setFillMode(FillMode.Winding)
        path.close()
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
        surface.clear(1.0,1.0,1.0,1.0)
        // 获取渲染表面矩形
        surface.drawPath(path,brush)
    }
    // 销毁设备/渲染相关资源
    public override open func destroyDeviceResources():Bool{
        // 创建的画刷需要销毁
        brush.release()
        // 创建的路径需要销毁
        path.release()
        return true
    }
}