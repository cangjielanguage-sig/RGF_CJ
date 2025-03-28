package rgfTest
import rgf.rgf_core.*
import rgf.rgf_core.macros.*

import std.time.{ DateTime }
import std.collection.{ArrayList}

@Abbr
@LifeCycle
public open class RgfWinTest <: WinBase{
    private let brush:SolidColorBrush
    private let red:SolidColorBrush
    private let textCore:TextCore
    private let textfmt:TextFormat
    private let textlyt:TextLayout
    private let radius:Float32 = 10.0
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
        surface.createSolidColorBrush(brush,"#808080",1.0)
        //  创建一个红色画刷
        surface.createSolidColorBrush(red,"#FF0000",1.0)
        // 创建文本相关内容
        surface.createTextCore(textCore)
        surface.createTextFormat(textfmt,24.0)
        surface.createTextLayout(textlyt,"RGF - TEST - TEXT",textfmt,Size(Int32.Max,60))
        return true;
    }
    // 绘制窗口
    public override open func onPaint(wRect:Rect):Unit{
        surface.clear(1.0,1.0,1.0,1.0)
        // 获取渲染表面矩形
        var rect:Rect = surface.getRect()
        rect = Rect(
            rect.left + 10,
            rect.top + 10,
            rect.right - 10,
            rect.bottom - 10
        )
        // 绘制白色矩形
        surface.fillRectangle(rect,brush)
        // 绘制文本
        surface.drawTexts(textCore,red,textlyt,originX:20.0,originY:20.0)
    }
}