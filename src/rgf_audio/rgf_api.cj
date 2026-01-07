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
import rgf.win_def.*


@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioInitialize ():BOOL;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioShutdown ():Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioLoadAudio (filename:LPCWSTR, clipName:LPCWSTR):BOOL;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioUnloadAudio (clipName:LPCWSTR):Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioPlay (clipName:LPCWSTR,  volume:Float32,  loop:BOOL):BOOL;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioStop (clipName:LPCWSTR):Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioPause (clipName:LPCWSTR):Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioResume (clipName:LPCWSTR):Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioSetVolume (clipName:LPCWSTR,  volume:Float32):Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioSetMasterVolume (volume:Float32):Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioStopAll ():Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioUnloadAll ():Unit;
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func rApiAudioUpdate ():Unit;