
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100710e0 <.text+0x700e0>:
100710e0:	55                   	push   ebp
100710e1:	8b ec                	mov    ebp,esp
100710e3:	56                   	push   esi
100710e4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100710e7:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100710ea:	85 f6                	test   esi,esi
100710ec:	75 13                	jne    0x10071101
100710ee:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100710f4:	85 c0                	test   eax,eax
100710f6:	74 06                	je     0x100710fe
100710f8:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100710fe:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10071101:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10071107:	85 c9                	test   ecx,ecx
10071109:	74 07                	je     0x10071112
1007110b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1007110e:	85 c0                	test   eax,eax
10071110:	75 27                	jne    0x10071139
10071112:	68 f8 01 00 00       	push   0x1f8
10071117:	51                   	push   ecx
10071118:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1007111e:	83 c4 08             	add    esp,0x8
10071121:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10071124:	85 c0                	test   eax,eax
10071126:	74 0c                	je     0x10071134
10071128:	c7 00 18 98 1b 10    	mov    DWORD PTR [eax],0x101b9818
1007112e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10071131:	5e                   	pop    esi
10071132:	5d                   	pop    ebp
10071133:	c3                   	ret
10071134:	33 c0                	xor    eax,eax
10071136:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10071139:	5e                   	pop    esi
1007113a:	5d                   	pop    ebp
1007113b:	c3                   	ret
