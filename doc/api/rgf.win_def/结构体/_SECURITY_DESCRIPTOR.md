# 结构体
## struct \_SECURITY\_DESCRIPTOR
```cj
@C
public struct _SECURITY_DESCRIPTOR
```


### func \_SECURITY\_DESCRIPTOR\(BYTE,BYTE,SECURITY\_DESCRIPTOR\_CONTROL,PSID,PSID,PACL,PACL\)
```cj
public _SECURITY_DESCRIPTOR(let Revision!: BYTE = 0, let Sbz1!: BYTE = 0, let Control!: SECURITY_DESCRIPTOR_CONTROL = 0, let Owner!: PSID = PSID(), let Group!: PSID = PSID(), let Sacl!: PACL = PACL(), let Dacl!: PACL = PACL())
```


参数: 

|名称|类型|描述|
|---|---|---|
|Revision|BYTE||
|Sbz1|BYTE||
|Control|SECURITY_DESCRIPTOR_CONTROL||
|Owner|PSID||
|Group|PSID||
|Sacl|PACL||
|Dacl|PACL||

