package rgfTest
import std.math.*
import rgf.rgf_core.*
import rgf.rgf_core.macros.*

@Dependent()

main(): Int64 {
    // 确保相对路径为exe所在目录
    rgfSetCurrentDirectoryToModule()
    let mainWin:RgfWinTest = RgfWinTest()
    let winClass:RgfWinContext = RgfWinContext()
    // 进入窗口处理函数
    rgfMain(
        {context:RgfContext=>
            //1. 注册窗口类
            rgfRegisterWinClass(winClass,"GF_",context,5,
                RgfWinClassStyle.DblClks | 
                RgfWinClassStyle.HRedraw | 
                RgfWinClassStyle.VRedraw
            )
            //2. 创建窗口
            mainWin.createWin(winClass,"test",
                Int32.Min,Int32.Min,500,500,0,
                RgfWinStyleEx.e2n(RgfWinStyleEx.Default),
                RgfWinStyle.OverlappedWindow | RgfWinStyle.Visible,
                context,substrate:RgfSubstrate.Direct2D,layered:false
            )
        },
        {context:RgfContext=>
            //3. 确保窗口被释放(安全释放)
            /*mainWin.destroyWin();*/
            //4. 注销窗口类
            rgfUnregisterWinClass(winClass)
        }
    )
    return 0
}