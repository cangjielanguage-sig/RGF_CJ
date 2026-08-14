package rgfPureTest
import std.math.*
import std.unittest.*
import std.unittest.testmacro.*
import rgf.rgf_core.*
import rgf.rgf_core.macros.*

@Dependent()

@Test
func TestCall(): Int64 {
    rsModRefToCurrDir()
    let mainWin:rwPureWin = rwPureWin()
    let winClass:WinContext = WinContext()
    rsMain(
        {=>
            //1. 注册窗口类
            rwRegister(winClass,"Pure_",
                WinClassStyle.DblClks | 
                WinClassStyle.HRedraw | 
                WinClassStyle.VRedraw
            )
            //2. 创建纯净窗口（无渲染能力，无渲染表面与渲染事件）
            mainWin.createWin(winClass,"PureWin",
                Int32.Min,Int32.Min,500,500,0,
                WinStyleEx.e2n(WinStyleEx.Default),
                WinStyle.e2n(WinStyle.OverlappedWindow)
            )
        },
        {=>
            //3. 确保窗口被释放(安全释放)
            /*mainWin.destroyWin();*/
            //4. 注销窗口类
            rwUnregister(winClass)
        }
    )
    return 0
}

main(): Int64 {
    TestCall()
    return 0
}
