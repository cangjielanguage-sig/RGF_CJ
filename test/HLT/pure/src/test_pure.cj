package rgfPureTest
import rgf.rgf_core.*
import std.time.{ DateTime }
import std.collection.{ArrayList}

/**
*  @brief 纯净窗口测试类
*  @note 继承 WinPure（无渲染能力）：类上不存在 surface、draw 等渲染成员与渲染事件，
*  仅具备窗口生命周期事件（created / wndProc / beforeCreate / beforeDestroy / destroyed）
*/
public open class rwPureWin <: WinPure{
    public init (){
    }

    // 创建纯净窗口
    public open func createWin(
        winCtxt:WinContext,lpWindowName:String,
		x:Int32, y:Int32, nWidth:Int32, nHeight:Int32,
		parent:RgfHwnd,
		dwExStyle:UInt32,
		dwStyle:UInt32
    ):RgfHwnd{
        // 使用 Substrate.Pure 创建纯净窗口（C++ 侧不创建任何渲染表面）
        return super.createWin(
            winCtxt,lpWindowName,x,y,nWidth,nHeight,parent,dwStyle,
            dwExStyle:dwExStyle,substrate:Substrate.Pure,layered:false,bgMod:BackGroundMod.CoverNotDraw
        ) 
    }

    // ---- 以下为事件方法（纯净窗口仅具备非渲染事件）

    // 窗口已创建完成
    public override open func created(hwnd:RgfHwnd,x:Int32, y:Int32, nWidth:Int32, nHeight:Int32):Unit{
        println("created hwnd=" + hwnd.toString() + " 尺寸:" + nWidth.toString() + "x" + nHeight.toString())
        // 显示窗口（与 HLT/base 一致）；不显示则消息循环等待窗口关闭，程序无法退出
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
    // 窗口销毁之前
    public override open func beforeDestroy():Unit{
        println("beforeDestroy")
    }
    // 窗口已销毁
    public override open func destroyed():Unit{
        println("destroyed")
    }
}
