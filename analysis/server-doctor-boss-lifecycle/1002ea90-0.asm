
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1002ea90 <.text+0x2da90>:
1002ea90:	55                   	push   ebp
1002ea91:	8b ec                	mov    ebp,esp
1002ea93:	83 ec 18             	sub    esp,0x18
1002ea96:	56                   	push   esi
1002ea97:	8b f1                	mov    esi,ecx
1002ea99:	68 54 d0 1a 10       	push   0x101ad054
1002ea9e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002eaa1:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1002eaa7:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1002eaad:	8d 45 f4             	lea    eax,[ebp-0xc]
1002eab0:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
1002eab7:	50                   	push   eax
1002eab8:	8d 45 e8             	lea    eax,[ebp-0x18]
1002eabb:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
1002eac2:	50                   	push   eax
1002eac3:	ff 76 04             	push   DWORD PTR [esi+0x4]
1002eac6:	c7 45 fc 00 00 10 42 	mov    DWORD PTR [ebp-0x4],0x42100000
1002eacd:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1002ead4:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
1002eadb:	c7 45 f0 00 00 10 c2 	mov    DWORD PTR [ebp-0x10],0xc2100000
1002eae2:	e8 49 b5 0e 00       	call   0x1011a030
1002eae7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002eaea:	83 c4 14             	add    esp,0x14
1002eaed:	8b ce                	mov    ecx,esi
1002eaef:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
1002eaf6:	00 00 00 
1002eaf9:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002eafc:	c7 80 08 01 00 00 04 	mov    DWORD PTR [eax+0x108],0x4
1002eb03:	00 00 00 
1002eb06:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002eb09:	c7 86 1c 03 00 00 f7 	mov    DWORD PTR [esi+0x31c],0xf7
1002eb10:	00 00 00 
1002eb13:	c7 86 24 02 00 00 00 	mov    DWORD PTR [esi+0x224],0x0
1002eb1a:	00 00 00 
1002eb1d:	f3 0f 10 05 d0 67 22 	movss  xmm0,DWORD PTR ds:0x102267d0
1002eb24:	10 
1002eb25:	f3 0f 11 80 64 01 00 	movss  DWORD PTR [eax+0x164],xmm0
1002eb2c:	00 
1002eb2d:	8b 06                	mov    eax,DWORD PTR [esi]
1002eb2f:	ff 90 3c 01 00 00    	call   DWORD PTR [eax+0x13c]
1002eb35:	5e                   	pop    esi
1002eb36:	8b e5                	mov    esp,ebp
1002eb38:	5d                   	pop    ebp
1002eb39:	c3                   	ret
