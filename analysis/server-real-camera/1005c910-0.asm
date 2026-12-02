
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005c910 <.text+0x5b910>:
1005c910:	55                   	push   ebp
1005c911:	8b ec                	mov    ebp,esp
1005c913:	83 ec 18             	sub    esp,0x18
1005c916:	56                   	push   esi
1005c917:	8b f1                	mov    esi,ecx
1005c919:	8b 06                	mov    eax,DWORD PTR [esi]
1005c91b:	ff 50 30             	call   DWORD PTR [eax+0x30]
1005c91e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c921:	68 e4 4a 1b 10       	push   0x101b4ae4
1005c926:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1005c92c:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1005c932:	8d 45 f4             	lea    eax,[ebp-0xc]
1005c935:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
1005c93c:	50                   	push   eax
1005c93d:	8d 45 e8             	lea    eax,[ebp-0x18]
1005c940:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
1005c947:	50                   	push   eax
1005c948:	ff 76 04             	push   DWORD PTR [esi+0x4]
1005c94b:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
1005c952:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1005c959:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1005c960:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
1005c967:	e8 c4 d6 0b 00       	call   0x1011a030
1005c96c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005c96f:	83 c4 14             	add    esp,0x14
1005c972:	8b ce                	mov    ecx,esi
1005c974:	68 10 a6 1a 10       	push   0x101aa610
1005c979:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1005c980:	00 00 00 
1005c983:	e8 08 ff ff ff       	call   0x1005c890
1005c988:	c7 86 80 00 00 00 30 	mov    DWORD PTR [esi+0x80],0x1005c830
1005c98f:	c8 05 10 
1005c992:	5e                   	pop    esi
1005c993:	8b e5                	mov    esp,ebp
1005c995:	5d                   	pop    ebp
1005c996:	c3                   	ret
