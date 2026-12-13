
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002f0d0 <.text+0x2e0d0>:
1002f0d0:	55                   	push   ebp
1002f0d1:	8b ec                	mov    ebp,esp
1002f0d3:	83 ec 18             	sub    esp,0x18
1002f0d6:	56                   	push   esi
1002f0d7:	8b f1                	mov    esi,ecx
1002f0d9:	8b 06                	mov    eax,DWORD PTR [esi]
1002f0db:	ff 50 30             	call   DWORD PTR [eax+0x30]
1002f0de:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002f0e1:	68 f4 9a 1a 10       	push   0x101a9af4
1002f0e6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002f0ec:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002f0f2:	8d 45 f4             	lea    eax,[ebp-0xc]
1002f0f5:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
1002f0fc:	50                   	push   eax
1002f0fd:	8d 45 e8             	lea    eax,[ebp-0x18]
1002f100:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
1002f107:	50                   	push   eax
1002f108:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002f10b:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
1002f112:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1002f119:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1002f120:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
1002f127:	e8 04 af 0e 00       	call   0x1011a030
1002f12c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002f12f:	83 c4 14             	add    esp,0x14
1002f132:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1002f139:	00 00 00 
1002f13c:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002f13f:	c7 80 08 01 00 00 08 	mov    DWORD PTR [eax+0x108],0x8
1002f146:	00 00 00 
1002f149:	c7 86 1c 03 00 00 ff 	mov    DWORD PTR [esi+0x31c],0xffffffff
1002f150:	ff ff ff 
1002f153:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1002f15a:	00 00 00 
1002f15d:	c7 86 80 00 00 00 80 	mov    DWORD PTR [esi+0x80],0x1002f080
1002f164:	f0 02 10 
1002f167:	5e                   	pop    esi
1002f168:	8b e5                	mov    esp,ebp
1002f16a:	5d                   	pop    ebp
1002f16b:	c3                   	ret
