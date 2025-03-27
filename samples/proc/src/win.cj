package rgfTest
import rgf.rgf_core.*
import rgf.rgf_core.macros.*

import std.time.{ DateTime }
import std.collection.{ArrayList}

@Abbr
@HookProc
@LifeCycle 
@Painter
public open class RgfWinTest <: RgfBase{
    private let brush:SolidColorBrush
    private let red:SolidColorBrush
    private let radius:Float32 = 10.0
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
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwExStyle,dwStyle,token,substrate:substrate,layered:layered,bgMod:RgfBackGroundMod.CoverNotDraw,drawInterval:0
        ) 
    }

    // 创建设备/渲染相关资源
    public override open func createDeviceResources():Bool{
        // 创建一个纯色画刷
        rgfRenderer.createSolidColorBrush(brush,"#808080",1.0)
        //  创建一个红色画刷
        rgfRenderer.createSolidColorBrush(red,"#FF0000",1.0)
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
    // 处理鼠标移动事件
    /*
        skip 表示当前函数可否跳过上锁
        若一个 @Paint[] 方法需要被另一个 @Paint[] 方法或 onPaint 方法调用
        则前者必须为 @Paint[skip=true] ，@Paint[] 默认为可跳过上锁模式
    */
    @Paint[skip=true/*可省略*/]
    func onMouseMove(e:RgfEvMouse):Unit{
        rgfRenderer.fillEllipseRadius(e.point,radius,radius,red)
    }

    // 窗口非客户区销毁
    func onNCDestroy(e:RgfEvCore):Unit{
        println("OUT")
    }

    // 测试宏
    @Paint[skip=false]
    func test():Unit{
        // test -> onMouseMove 是一个绘制调用链
        // 目前宏支持识别 直接调用的成员函数 以及 this 修饰的成员函数
        this.onMouseMove(RgfEvMouse(0,0,0))
    }
}