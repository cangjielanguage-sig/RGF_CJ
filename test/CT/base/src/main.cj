package rgfTest
import std.math.*
import std.unittest.*
import std.unittest.testmacro.*
import rgf.rgf_core.*
import rgf.rgf_core.macros.*
//import std.core.sleep

@Dependent()

@Test
func TestCall(): Int64 {
    rsModRefToCurrDir()
    let mainWin:rwTest = rwTest()
    let winClass:WinContext = WinContext()
    rgfMain(
        {=>
            //1. 注册窗口类
            rgfRegisterWinClass(winClass,"GF_",
                WinClassStyle.DblClks | 
                WinClassStyle.HRedraw | 
                WinClassStyle.VRedraw
            )
            //2. 创建 Direct2D 窗口输出内容
            mainWin.createWin(winClass,"test",
                Int32.Min,Int32.Min,500,500,0,
                WinStyleEx.e2n(WinStyleEx.Default),
                WinStyle.e2n(WinStyle.OverlappedWindow),
                substrate:Substrate.Direct2D,layered:false
            )
            //3. 创建 Direct2D 窗口输出内容
            mainWin.createWin(winClass,"test",
                Int32.Min,Int32.Min,500,500,0,
                WinStyleEx.e2n(WinStyleEx.Default),
                WinStyle.e2n(WinStyle.OverlappedWindow),
                substrate:Substrate.GdiPlus,layered:false
            )
        },
        {=>
            //3. 确保窗口被释放(安全释放)
            /*mainWin.destroyWin();*/
            //4. 注销窗口类
            rgfUnregisterWinClass(winClass)
        }
    )
    //println("OUT")
    //sleep(Duration.second * 5);
    //println("END")
    return 0
}

main(): Int64 {
    TestCall()
    return 0
}