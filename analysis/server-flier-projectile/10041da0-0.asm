
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041da0 <.text+0x40da0>:
10041da0:	55                   	push   ebp
10041da1:	8b ec                	mov    ebp,esp
10041da3:	83 ec 18             	sub    esp,0x18
10041da6:	56                   	push   esi
10041da7:	8b f1                	mov    esi,ecx
10041da9:	ba 34 fb 1a 10       	mov    edx,0x101afb34
10041dae:	68 40 fb 1a 10       	push   0x101afb40
10041db3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041db6:	c7 80 08 01 00 00 05 	mov    DWORD PTR [eax+0x108],0x5
10041dbd:	00 00 00 
10041dc0:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10041dc5:	2b 90 98 00 00 00    	sub    edx,DWORD PTR [eax+0x98]
10041dcb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041dce:	89 10                	mov    DWORD PTR [eax],edx
10041dd0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041dd3:	c7 80 0c 01 00 00 02 	mov    DWORD PTR [eax+0x10c],0x2
10041dda:	00 00 00 
10041ddd:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041de0:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10041de6:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
10041dec:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041def:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
10041df6:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
10041dfd:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10041e04:	c7 80 4c 01 00 00 04 	mov    DWORD PTR [eax+0x14c],0x4
10041e0b:	00 00 00 
10041e0e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e11:	c7 45 e8 00 00 00 00 	mov    DWORD PTR [ebp-0x18],0x0
10041e18:	c7 45 ec 00 00 00 00 	mov    DWORD PTR [ebp-0x14],0x0
10041e1f:	c7 45 f0 00 00 00 00 	mov    DWORD PTR [ebp-0x10],0x0
10041e26:	c7 80 50 01 00 00 00 	mov    DWORD PTR [eax+0x150],0x437f0000
10041e2d:	00 7f 43 
10041e30:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e33:	c7 80 54 01 00 00 00 	mov    DWORD PTR [eax+0x154],0x43000000
10041e3a:	00 00 43 
10041e3d:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e40:	c7 80 58 01 00 00 00 	mov    DWORD PTR [eax+0x158],0x0
10041e47:	00 00 00 
10041e4a:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e4d:	c7 80 5c 01 00 00 00 	mov    DWORD PTR [eax+0x15c],0x0
10041e54:	00 00 00 
10041e57:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e5a:	c7 80 60 01 00 00 64 	mov    DWORD PTR [eax+0x160],0x64
10041e61:	00 00 00 
10041e64:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e67:	c7 80 34 01 00 00 00 	mov    DWORD PTR [eax+0x134],0x0
10041e6e:	00 00 00 
10041e71:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e74:	c7 80 48 01 00 00 00 	mov    DWORD PTR [eax+0x148],0x3f000000
10041e7b:	00 00 3f 
10041e7e:	8d 45 f4             	lea    eax,[ebp-0xc]
10041e81:	50                   	push   eax
10041e82:	8d 45 e8             	lea    eax,[ebp-0x18]
10041e85:	50                   	push   eax
10041e86:	ff 76 04             	push   DWORD PTR [esi+0x4]
10041e89:	e8 a2 81 0d 00       	call   0x1011a030
10041e8e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041e91:	ff b0 b4 00 00 00    	push   DWORD PTR [eax+0xb4]
10041e97:	ff 15 58 2f 22 10    	call   DWORD PTR ds:0x10222f58
10041e9d:	83 c4 18             	add    esp,0x18
10041ea0:	66 0f 6e c0          	movd   xmm0,eax
10041ea4:	0f 5b c0             	cvtdq2ps xmm0,xmm0
10041ea7:	f3 0f 5c 05 90 13 1a 	subss  xmm0,DWORD PTR ds:0x101a1390
10041eae:	10 
10041eaf:	f3 0f 2c c0          	cvttss2si eax,xmm0
10041eb3:	89 86 dc 00 00 00    	mov    DWORD PTR [esi+0xdc],eax
10041eb9:	5e                   	pop    esi
10041eba:	8b e5                	mov    esp,ebp
10041ebc:	5d                   	pop    ebp
10041ebd:	c3                   	ret
