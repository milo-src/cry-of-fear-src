
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1005ca80 <.text+0x5ba80>:
1005ca80:	55                   	push   ebp
1005ca81:	8b ec                	mov    ebp,esp
1005ca83:	83 ec 18             	sub    esp,0x18
1005ca86:	56                   	push   esi
1005ca87:	8d 45 e8             	lea    eax,[ebp-0x18]
1005ca8a:	8b f1                	mov    esi,ecx
1005ca8c:	50                   	push   eax
1005ca8d:	8d 45 f4             	lea    eax,[ebp-0xc]
1005ca90:	50                   	push   eax
1005ca91:	6a 02                	push   0x2
1005ca93:	e8 b8 1d fb ff       	call   0x1000e850
1005ca98:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005ca9b:	83 ec 18             	sub    esp,0x18
1005ca9e:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
1005caa3:	f3 0f 11 80 58 02 00 	movss  DWORD PTR [eax+0x258],xmm0
1005caaa:	00 
1005caab:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005caae:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
1005cab3:	f3 0f 11 80 5c 02 00 	movss  DWORD PTR [eax+0x25c],xmm0
1005caba:	00 
1005cabb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005cabe:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
1005cac3:	f3 0f 11 80 60 02 00 	movss  DWORD PTR [eax+0x260],xmm0
1005caca:	00 
1005cacb:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1005cace:	f3 0f 10 80 60 02 00 	movss  xmm0,DWORD PTR [eax+0x260]
1005cad5:	00 
1005cad6:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005cad9:	f2 0f 11 44 24 10    	movsd  QWORD PTR [esp+0x10],xmm0
1005cadf:	f3 0f 10 80 5c 02 00 	movss  xmm0,DWORD PTR [eax+0x25c]
1005cae6:	00 
1005cae7:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005caea:	f2 0f 11 44 24 08    	movsd  QWORD PTR [esp+0x8],xmm0
1005caf0:	f3 0f 10 80 58 02 00 	movss  xmm0,DWORD PTR [eax+0x258]
1005caf7:	00 
1005caf8:	0f 5a c0             	cvtps2pd xmm0,xmm0
1005cafb:	f2 0f 11 04 24       	movsd  QWORD PTR [esp],xmm0
1005cb00:	68 5c 4b 1b 10       	push   0x101b4b5c
1005cb05:	6a 01                	push   0x1
1005cb07:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1005cb0d:	83 c4 20             	add    esp,0x20
1005cb10:	5e                   	pop    esi
1005cb11:	8b e5                	mov    esp,ebp
1005cb13:	5d                   	pop    ebp
1005cb14:	c3                   	ret
