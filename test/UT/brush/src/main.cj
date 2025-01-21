package rgfTest
import std.unittest.*
import std.unittest.testmacro.*
import rgf.rgf_core.{ RgfWinContext,RgfContext,rgfRegisterWinClass,rgfUnregisterWinClass,RgfSubstrate,rgfMain,rgfSetCurrentDirectoryToModule }



@Test
func TestCall(): Int64 {
    // 确保相对路径为exe所在目录
    rgfSetCurrentDirectoryToModule()
    let mainWin:RgfWinTest = RgfWinTest()
    let winClass:RgfWinContext = RgfWinContext()
    // 进入窗口处理函数
    rgfMain(
        {context:RgfContext=>
            //1. 注册窗口类
            rgfRegisterWinClass(winClass,"GF_",context,5,0x0008 | 0x0002 | 0x0001)
            //2. 创建窗口
            mainWin.createWin(winClass,"test",Int32.Min,Int32.Min,500,500,0,0,
                0x00000000 | 0x00C00000 | 0x00080000 | 0x00040000 | 0x00020000 | 0x00010000 | 0x10000000/*WS_VISIBLE*/,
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

main(): Int64 {
    TestCall()
    return 0
}