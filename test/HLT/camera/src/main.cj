package rgfTest
import std.unittest.*
import std.unittest.testmacro.*
import rgf.rgf_core.*
import rgf.rgf_camera.*
import rgf.rgf_core.macros.*

@Dependent()

@Test
func TestCall(): Int64 {
    let mainWin:CameraWin = CameraWin()
    let winClass:WinContext = WinContext()
    rsMain(
        {=>
            //1. 注册窗口类
            rwRegister(winClass,"GF_",WinClassStyle.e2n(WinClassStyle.Default))
            //2. 创建窗口
            mainWin.createWin(winClass,"test",
                Int32.Min,Int32.Min,500,500,0,
                WinStyle.e2n(WinStyle.OverlappedWindow),
                substrate:Substrate.Direct2D
            )
    },mode:RunMode.SysThreadAndAsyn)

    let camera = CameraManager()
    if(camera.initialize()){ // 初始化相机
        if(camera.loadDevices() && camera.deviceCount > 0){ // 载入所以相机设备，并且有效设备数量 > 0
            let fmts = camera.getDeviceFormats(0); // 获取第一个设备的所有格式数据
            if(fmts.size > 0 && camera.select(0,fmts[0].size)){ // 以默认的色彩格式选中第一个设备（默认格式RGF使用无需进行转换）
                while(!ruFinished()){
                    if(let Some(frame) <- camera.frameLock()){ // 获取帧的数据
                        mainWin.updateFrame(frame,fmts[0].size.width,fmts[0].size.height) // 在这里刷新位图图像
                        camera.frameUnLock(); // 解锁当前帧
                    }
                    sleep(Duration.millisecond * 30) // 帧率 30fps
                }
            }
            camera.unselect(); // 取消选择
        }
        camera.shutdown(); // 关闭
    }

    return 0
}

main(): Int64 {
    TestCall()
    rsEnd(0) // 在仓颉中使用 SysThreadAndAsyn、 SysThreadAndWait 模式时。调试状态下可能导致误报
    return 0
}