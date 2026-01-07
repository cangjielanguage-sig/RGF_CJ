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
package rgf.win_def

@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func CreateTimerQueueTimer (phNewTimer:PHANDLE, TimerQueue:HANDLE , Callback:WAITORTIMERCALLBACK , Parameter:PVOID , DueTime:DWORD , Period:DWORD , Flags:ULONG ):WINBOOL;
public func wCreateTimerQueueTimer (phNewTimer:PHANDLE, TimerQueue:HANDLE , Callback:WAITORTIMERCALLBACK , Parameter:PVOID , DueTime:DWORD , Period:DWORD , Flags:ULONG):WINBOOL { 
    return unsafe { CreateTimerQueueTimer(phNewTimer,TimerQueue,Callback,Parameter,DueTime,Period,Flags) } 
}
@CallingConv[CDECL]//@CallingConv[STDCALL]
foreign func DeleteTimerQueueTimer (TimerQueue:HANDLE, Timer:HANDLE , CompletionEvent:HANDLE):WINBOOL;
public func wDeleteTimerQueueTimer (TimerQueue:HANDLE, Timer:HANDLE , CompletionEvent:HANDLE):WINBOOL { 
    return unsafe { DeleteTimerQueueTimer(TimerQueue,Timer,CompletionEvent) } 
}