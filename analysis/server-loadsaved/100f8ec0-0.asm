
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f8ec0 <.text+0xf7ec0>:
100f8ec0:	56                   	push   esi
100f8ec1:	8b f1                	mov    esi,ecx
100f8ec3:	6a 01                	push   0x1
100f8ec5:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100f8ec8:	f3 0f 2c 82 50 01 00 	cvttss2si eax,DWORD PTR [edx+0x150]
100f8ecf:	00 
100f8ed0:	f3 0f 10 82 e0 01 00 	movss  xmm0,DWORD PTR [edx+0x1e0]
100f8ed7:	00 
100f8ed8:	50                   	push   eax
100f8ed9:	83 ec 08             	sub    esp,0x8
100f8edc:	8d 82 54 01 00 00    	lea    eax,[edx+0x154]
100f8ee2:	f3 0f 11 44 24 04    	movss  DWORD PTR [esp+0x4],xmm0
100f8ee8:	f3 0f 10 82 dc 01 00 	movss  xmm0,DWORD PTR [edx+0x1dc]
100f8eef:	00 
100f8ef0:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100f8ef5:	50                   	push   eax
100f8ef6:	e8 55 0d 02 00       	call   0x10119c50
100f8efb:	8b 06                	mov    eax,DWORD PTR [esi]
100f8efd:	83 c4 10             	add    esp,0x10
100f8f00:	f3 0f 10 86 dc 00 00 	movss  xmm0,DWORD PTR [esi+0xdc]
100f8f07:	00 
100f8f08:	8b ce                	mov    ecx,esi
100f8f0a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100f8f0f:	ff 50 08             	call   DWORD PTR [eax+0x8]
100f8f12:	c7 46 78 a0 8c 0e 10 	mov    DWORD PTR [esi+0x78],0x100e8ca0
100f8f19:	5e                   	pop    esi
100f8f1a:	c2 10 00             	ret    0x10
