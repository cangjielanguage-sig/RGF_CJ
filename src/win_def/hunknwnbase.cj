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

public type UCHAR = UInt8
public type UINT16 = UInt16
public type ULONGLONG = UInt64
@C
public struct _GUID {
    public let Data1:UINT32;
    public let Data2:UINT16;
    public let Data3:UINT16;
    public let Data4:VArray<UCHAR,$8>;
    public const init(){
        Data1 = 0;
        Data2 = 0;
        Data3 = 0;
        Data4 = [0,0,0,0,0,0,0,0]
    }
    public const init(l:UINT32,w1:UINT16,w2:UINT16,b1:UCHAR,b2:UCHAR,b3:UCHAR,b4:UCHAR,b5:UCHAR,b6:UCHAR,b7:UCHAR,b8:UCHAR){
        Data1 = l;
        Data2 = w1;
        Data3 = w2;
        Data4 = [b1,b2,b3,b4,b5,b6,b7,b8]
    }
}
public type GUID = _GUID
public type IID = _GUID
public type LPIID = CPointer<IID>
public type REFIID = CPointer<IID>
public type REFCLSID = CPointer<IID>
public type HRESULT = LONG
@C
public struct IUnknown {
    public var lpVtbl:CPointer<Unit/*IUnknownVtbl*/> = CPointer<Unit>();
};
@C
public struct IUnknownVtbl {
    public var QueryInterface:CFunc<(CPointer<IUnknown>,REFIID,CPointer<LPVOID>) -> HRESULT> = CFunc<(CPointer<IUnknown>,REFIID,CPointer<LPVOID>) -> HRESULT>(CPointer<Unit>())
    public var AddRef:CFunc<(CPointer<IUnknown>) -> ULONG> = CFunc<(CPointer<IUnknown>) -> ULONG>(CPointer<Unit>())
    public var Release:CFunc<(CPointer<IUnknown>) -> ULONG> = CFunc<(CPointer<IUnknown>) -> ULONG>(CPointer<Unit>())
} 
public type LPUNKNOWN = CPointer<IUnknown>