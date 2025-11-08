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
package rgf.rgf_audio
import rgf.rgf_core.{ruStrToWStr,ruFree}

/**
* @brief 音频管理类
*/
public class AudioManager{
    /**
    * @brief 初始化音频播放能力
    * @return 是否成功
    */
    public static func initialize ():Bool{
        unsafe{ rApiAudioInitialize() } == 1
    }
    /**
    * @brief 关闭音频播放能力
    */
    public static func shutdown ():Unit{
        unsafe{ rApiAudioShutdown() }
    }
    /**
    * @brief 加载音频
    * @param filename wav文件路径
    * @param clipName 名称
    * @return 是否成功
    */
    public static func loadAudio (filename:String, clipName:String):Bool{
        let fn:CPointer<Int16> = unsafe{ ruStrToWStr(filename) }
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        let tmp:Bool = unsafe{ rApiAudioLoadAudio(fn,cn) } == 1
        unsafe{
            ruFree(CPointer<Unit>(fn))
            ruFree(CPointer<Unit>(cn))
        }
        return tmp
    }
    /**
    * @brief 卸载音频
    * @param clipName 名称
    */
    public static func unloadAudio (clipName:String):Unit{
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        unsafe{ rApiAudioUnloadAudio(cn) }
        unsafe{
            ruFree(CPointer<Unit>(cn))
        }
    }
    /**
    * @brief 播放音频
    * @param clipName 名称
    * @param volume 音量 0~1.0
    * @param loop 循环播放
    * @return 是否成功
    */
    public static func play (clipName:String,  volume:Float32,  loop:Bool):Bool{
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        let tmp:Bool = unsafe{ rApiAudioPlay(cn,max(min(volume,1.0),0.0),if(loop){1}else{0}) } == 1
        unsafe{
            ruFree(CPointer<Unit>(cn))
        }
        return tmp
    }
    /**
    * @brief 停止音频
    * @param clipName 名称
    */
    public static func stop (clipName:String):Unit{
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        unsafe{ rApiAudioStop(cn) }
        unsafe{
            ruFree(CPointer<Unit>(cn))
        }
    }
    /**
    * @brief 暂停音频
    * @param clipName 名称
    */
    public static func pause (clipName:String):Unit{
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        unsafe{ rApiAudioPause(cn) }
        unsafe{
            ruFree(CPointer<Unit>(cn))
        }
    }
    /**
    * @brief 继续音频
    * @param clipName 名称
    */
    public static func resume (clipName:String):Unit{
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        unsafe{ rApiAudioResume(cn) }
        unsafe{
            ruFree(CPointer<Unit>(cn))
        }
    }
    /**
    * @brief 设置音频音量
    * @param clipName 名称
    * @param volume 音量 0~1.0
    */
    public static func setVolume (clipName:String,  volume:Float32):Unit{
        let cn:CPointer<Int16> = unsafe{ ruStrToWStr(clipName) }
        unsafe{ rApiAudioSetVolume(cn,volume) }
        unsafe{
            ruFree(CPointer<Unit>(cn))
        }
    }
    /**
    * @brief 设置主设备音量
    * @param volume 音量 0~1.0
    */
    public static func setMasterVolume (volume:Float32):Unit{
        unsafe{ rApiAudioSetMasterVolume(max(min(volume,1.0),0.0)) }
    }
    /**
    * @brief 停止所有音频
    */
    public static func stopAll ():Unit{
        unsafe{ rApiAudioStopAll() }
    }
    /**
    * @brief 卸载所有音频文件
    */
    public static func unloadAll ():Unit{
        unsafe{ rApiAudioUnloadAll() }
    }
    /**
    * @brief 更新状态
    */
    public static func update ():Unit{
        unsafe{ rApiAudioUpdate() }
    }
}