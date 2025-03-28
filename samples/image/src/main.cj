package rgfTest
import std.math.*
import rgf.rgf_core.*
import rgf.rgf_core.macros.*

@Dependent()

main(): Int64 {
    // 确保相对路径为exe所在目录
    rgfSetCurrentDirectoryToModule()
    let mainWin:RgfWinTest = RgfWinTest()
    let winClass:WinContext = WinContext()
    // 进入窗口处理函数
    rgfMain(
        {context:Context=>
            //1. 注册窗口类
            rgfRegisterWinClass(winClass,"GF_",context,5,
                WinClassStyle.DblClks | 
                WinClassStyle.HRedraw | 
                WinClassStyle.VRedraw
            )
            //2. 创建窗口
            mainWin.createWin(winClass,"test",
                Int32.Min,Int32.Min,500,500,0,
                WinStyleEx.e2n(WinStyleEx.Default),
                WinStyle.OverlappedWindow | WinStyle.Visible,
                context,substrate:Substrate.Direct2D,layered:false
            )
        },
        {context:Context=>
            //3. 确保窗口被释放(安全释放)
            /*mainWin.destroyWin();*/
            //4. 注销窗口类
            rgfUnregisterWinClass(winClass)
        }
    )
    return 0
}