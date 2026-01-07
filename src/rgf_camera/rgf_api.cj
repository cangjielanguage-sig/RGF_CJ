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
package rgf.rgf_camera
import rgf.win_def.*

type PackageClass = CPointer<Unit>;         //MFCamera*
type RgfCameraFormat = CPointer<Unit>;      //CameraFormat*

/**
* @brief 帧尺寸
*/
@C
public struct CameraSize {
    /**
    * @brief 帧宽度
    */
    public let width:UINT32 = 0;
    /**
    * @brief 高度
    */
    public let height:UINT32 = 0;
};
/**
* @brief 帧格式
*/
@C
public struct CameraFormat {
    /**
    * @brief 帧尺寸
    */
    public let size:CameraSize = CameraSize() ;
    /**
    * @brief 帧数据格式类型
    */
    public let subtype:GUID = GUID();
    /**
    * @brief 帧率
    */
    public let fps:Float64 = 0.0;
};

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassCreate ():PackageClass;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassRelease (mfClass:PackageClass):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassInitialize (mfClass:PackageClass):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassShutdown (mfClass:PackageClass):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassLoadDevices (mfClass:PackageClass):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassUnloadDevices (mfClass:PackageClass):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassDeviceCount (mfClass:PackageClass):UINT32;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassGetDeviceName (mfClass:PackageClass, idx:UINT32):LPWSTR;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassGetDeviceFormats (mfClass:PackageClass, idx:UINT32, outCount:CPointer<SIZE_T>):RgfCameraFormat;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassSelect (mfClass:PackageClass, idx:UINT32, subtype:GUID, size:CameraSize):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassUnselect (mfClass:PackageClass):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassFrameLock (mfClass:PackageClass,ppbBuffer:CPointer<CPointer<BYTE>>, pcbMaxLength:CPointer<DWORD>,  pcbCurrentLength:CPointer<DWORD>):Bool;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiMfClassFrameUnLock (mfClass:PackageClass):Bool;