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
    rgfSetCurrentDirectoryToModule()
    let mainWin:RgfWinTest = RgfWinTest()
    let winClass:RgfWinContext = RgfWinContext()
    rgfMain(
        {context:RgfContext=>
            //1. 注册窗口类
            rgfRegisterWinClass(winClass,"GF_",context,5,
                RgfWinClassStyle.DblClks | 
                RgfWinClassStyle.HRedraw | 
                RgfWinClassStyle.VRedraw
            )
            //2. 创建窗口
            //2. 创建窗口
            mainWin.createWin(winClass,"test",
                Int32.Min,Int32.Min,500,500,0,
                RgfWinStyleEx.e2n(RgfWinStyleEx.Default),
                RgfWinStyle.e2n(RgfWinStyle.OverlappedWindow),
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
    //println("OUT")
    //sleep(Duration.second * 5);
    //println("END")
    return 0
}

main(): Int64 {
    TestCall()
    return 0
}