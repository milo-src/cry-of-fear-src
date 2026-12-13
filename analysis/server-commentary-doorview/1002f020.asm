
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002f020 <.text+0x2e020>:
1002f020:	55                   	push   ebp
1002f021:	8b ec                	mov    ebp,esp
1002f023:	56                   	push   esi
1002f024:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1002f027:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002f02a:	85 f6                	test   esi,esi
1002f02c:	75 13                	jne    0x1002f041
1002f02e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
1002f034:	85 c0                	test   eax,eax
1002f036:	74 06                	je     0x1002f03e
1002f038:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002f03e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002f041:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
1002f047:	85 c9                	test   ecx,ecx
1002f049:	74 07                	je     0x1002f052
1002f04b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002f04e:	85 c0                	test   eax,eax
1002f050:	75 27                	jne    0x1002f079
1002f052:	68 68 03 00 00       	push   0x368
1002f057:	51                   	push   ecx
1002f058:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002f05e:	83 c4 08             	add    esp,0x8
1002f061:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
1002f064:	85 c0                	test   eax,eax
1002f066:	74 0c                	je     0x1002f074
1002f068:	c7 00 ac d4 1a 10    	mov    DWORD PTR [eax],0x101ad4ac
1002f06e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002f071:	5e                   	pop    esi
1002f072:	5d                   	pop    ebp
1002f073:	c3                   	ret
1002f074:	33 c0                	xor    eax,eax
1002f076:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
1002f079:	5e                   	pop    esi
1002f07a:	5d                   	pop    ebp
1002f07b:	c3                   	ret
