
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fe9d0 <.text+0xfd9d0>:
100fe9d0:	56                   	push   esi
100fe9d1:	8b f1                	mov    esi,ecx
100fe9d3:	57                   	push   edi
100fe9d4:	83 be dc 00 00 00 00 	cmp    DWORD PTR [esi+0xdc],0x0
100fe9db:	0f 85 81 00 00 00    	jne    0x100fea62
100fe9e1:	8b 7e 04             	mov    edi,DWORD PTR [esi+0x4]
100fe9e4:	8b 97 d8 01 00 00    	mov    edx,DWORD PTR [edi+0x1d8]
100fe9ea:	85 d2                	test   edx,edx
100fe9ec:	74 20                	je     0x100fea0e
100fe9ee:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100fe9f3:	8b 88 98 00 00 00    	mov    ecx,DWORD PTR [eax+0x98]
100fe9f9:	03 ca                	add    ecx,edx
100fe9fb:	8d 51 01             	lea    edx,[ecx+0x1]
100fe9fe:	66 90                	xchg   ax,ax
100fea00:	8a 01                	mov    al,BYTE PTR [ecx]
100fea02:	41                   	inc    ecx
100fea03:	84 c0                	test   al,al
100fea05:	75 f9                	jne    0x100fea00
100fea07:	2b ca                	sub    ecx,edx
100fea09:	83 f9 01             	cmp    ecx,0x1
100fea0c:	73 54                	jae    0x100fea62
100fea0e:	f3 0f 10 47 10       	movss  xmm0,DWORD PTR [edi+0x10]
100fea13:	83 ec 18             	sub    esp,0x18
100fea16:	0f 5a c0             	cvtps2pd xmm0,xmm0
100fea19:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
100fea1f:	f3 0f 10 47 0c       	movss  xmm0,DWORD PTR [edi+0xc]
100fea24:	0f 5a c0             	cvtps2pd xmm0,xmm0
100fea27:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
100fea2d:	f3 0f 10 47 08       	movss  xmm0,DWORD PTR [edi+0x8]
100fea32:	0f 5a c0             	cvtps2pd xmm0,xmm0
100fea35:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
100fea3a:	68 94 eb 1d 10       	push   0x101deb94
100fea3f:	6a 04                	push   0x4
100fea41:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100fea47:	8b 06                	mov    eax,DWORD PTR [esi]
100fea49:	83 c4 1c             	add    esp,0x1c
100fea4c:	8b ce                	mov    ecx,esi
100fea4e:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
100fea55:	ff 50 08             	call   DWORD PTR [eax+0x8]
100fea58:	5f                   	pop    edi
100fea59:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
100fea60:	5e                   	pop    esi
100fea61:	c3                   	ret
100fea62:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fea65:	8b ce                	mov    ecx,esi
100fea67:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
100fea6e:	00 00 00 
100fea71:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100fea74:	c7 80 08 01 00 00 00 	mov    DWORD PTR [eax+0x108],0x0
100fea7b:	00 00 00 
100fea7e:	c7 46 78 00 eb 0f 10 	mov    DWORD PTR [esi+0x78],0x100feb00
100fea85:	e8 46 90 f1 ff       	call   0x10017ad0
100fea8a:	8b 06                	mov    eax,DWORD PTR [esi]
100fea8c:	8b ce                	mov    ecx,esi
100fea8e:	5f                   	pop    edi
100fea8f:	c7 86 80 00 00 00 a0 	mov    DWORD PTR [esi+0x80],0x100ffea0
100fea96:	fe 0f 10 
100fea99:	5e                   	pop    esi
100fea9a:	ff 60 30             	jmp    DWORD PTR [eax+0x30]
