/**
 * Copyright 2025 RaoZiJun
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
/**
* @intro rgf.rgf_camera是RGF框架专门负责摄像头图像数据采集的包，使用本包必须确保额外链接 rgfmf 库。
*/
package rgf.rgf_camera
import rgf.rgf_core.{ruWStrToStr,ruFree}
import rgf.win_def.*
import std.collection.ArrayList



/**
* @brief 摄像头管理类
*/
public class CameraManager{
    let cppObjPtr:PackageClass
    public init(){
        cppObjPtr = unsafe{ rApiMfClassCreate () }
    }
    ~init(){
        unsafe{ rApiMfClassRelease (cppObjPtr) }
    }

    /**
     * @brief 初始化摄像头管理器
     * @return 返回是否成功
    */
    public func initialize ():Bool{
        unsafe{ rApiMfClassInitialize(cppObjPtr) }
    }
    /**
     * @brief 关闭摄像头管理器
     * @return 返回是否成功
    */
    public func shutdown ():Bool{
        unsafe{ rApiMfClassShutdown(cppObjPtr) }
    }
    /**
     * @brief 载入设备集合
     * @return 返回是否成功且数量非0
    */
    public func loadDevices ():Bool{
        unsafe{ rApiMfClassLoadDevices(cppObjPtr) }
    }
    /**
     * @brief 卸载设备集合
     * @return 返回是否成功
    */
    public func unloadDevices ():Bool{
        unsafe{ rApiMfClassUnloadDevices(cppObjPtr) }
    }
    /**
     * @brief 获取设备数量
     * @return 返回数量
    */
    public prop deviceCount:UInt32{
        get(){ unsafe{ rApiMfClassDeviceCount(cppObjPtr) } }
    }
    /**
     * @brief 获取指定设备名称
     * @return 返回字符串（需要释放）
    */
    public func getDeviceName (mfClass:PackageClass, idx:UInt32):String{
        let wstrPtr = unsafe{ rApiMfClassGetDeviceName(cppObjPtr,idx) }
        let retv:String = unsafe{ ruWStrToStr(wstrPtr) } 
        unsafe{ LibC.free<WCHAR>(wstrPtr) }
        retv
    }
    /**
     * @brief 获取指定设备所有格式
     * @return 返回格式数组
    */
    public func getDeviceFormats (idx: UInt32):Array<CameraFormat>{
        let countPtr = unsafe{ LibC.malloc<SIZE_T>() }
        let fmtArr = CPointer<CameraFormat>(unsafe{ rApiMfClassGetDeviceFormats(cppObjPtr,idx,countPtr) })
        let count = unsafe{ countPtr.read() }
        unsafe{ LibC.free(countPtr) }
        let arr = ArrayList<CameraFormat>()
        for(e in 0..Int64(count)){
            arr.add(unsafe{ (fmtArr + e).read() })
        }
        ruFree(CPointer<Unit>(fmtArr))
        arr.toArray()
    }
    /**
     * @brief 选中设备及格式
     * @return 返回是否成功
    */
    public func select (idx:UInt32, size:CameraSize, subtype!:GUID = GUID(22 ,0x0000, 0x0010u16, 0x80, 0x00, 0x00, 0xaa, 0x00, 0x38, 0x9b, 0x71)):Bool{
        unsafe{ rApiMfClassSelect(cppObjPtr,idx,subtype,size) }
    }
    /**
     * @brief 取消选中设备及格式
     * @return 返回是否成功
    */
    public func unselect ():Bool{
        unsafe{ rApiMfClassUnselect(cppObjPtr) }
    }
    /**
     * @brief 帧锁定，获取帧数据
     * @return 返回是否成功
    */
    public func frameLock ():?FrameData{
        var fData = FrameData()
        unsafe{ rApiMfClassFrameLock(cppObjPtr,inout fData.data,inout fData.maxLen,inout fData.currentLength) }
        if(fData.data.isNull()){ return None }
        fData
    }
    /**
     * @brief 帧解锁
     * @return 返回是否成功
    */
    public func frameUnLock ():Bool{
        unsafe{ rApiMfClassFrameUnLock(cppObjPtr) }
    }
}
/**
* @brief 摄像头采集到的单帧数据
*/
public struct FrameData {
    /**
    * @brief 帧数据指针
    */
    public var data = CPointer<BYTE>()
    /**
    * @brief 帧数据最大长度
    */
    public var maxLen:DWORD = 0;
    /**
    * @brief 帧数据长度
    */
    public var currentLength:DWORD = 0;
};