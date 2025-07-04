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

public type SHORT = Int16
public type PBYTE = CPointer<BYTE>
public type LPBYTE = CPointer<BYTE>
public type PVOID = CPointer<Unit>
public type PVOID64 = CPointer<Unit>
@C
public struct _ACL {
    public _ACL(
        let AclRevision!:BYTE = 0,
        let Sbz1!:BYTE = 0,
        let AclSize!:WORD =0,
        let AceCount!:WORD =0,
        let Sbz2!:WORD =0
    ){}
}
public type ACL = _ACL
public type PACL = CPointer<ACL>
@C
public struct _SECURITY_DESCRIPTOR {
    public _SECURITY_DESCRIPTOR(
        let Revision!:BYTE = 0,
        let Sbz1!:BYTE = 0,
        let Control!:SECURITY_DESCRIPTOR_CONTROL = 0,
        let Owner!:PSID = PSID(),
        let Group!:PSID = PSID(),
        let Sacl!:PACL = PACL(),
        let Dacl!:PACL = PACL()
    ){}
};
public type SECURITY_DESCRIPTOR = _SECURITY_DESCRIPTOR
public type PSECURITY_DESCRIPTOR = CPointer<_SECURITY_DESCRIPTOR>
public type PSID = PVOID
public type SECURITY_DESCRIPTOR_CONTROL = WORD
public type PSECURITY_DESCRIPTOR_CONTROL = CPointer<SECURITY_DESCRIPTOR_CONTROL>
public type SECURITY_INFORMATION = DWORD
public type PSECURITY_INFORMATION = CPointer<SECURITY_INFORMATION>