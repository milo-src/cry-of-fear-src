
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100adf00 <.text+0xacf00>:
100adf00:	55                   	push   ebp
100adf01:	8b ec                	mov    ebp,esp
100adf03:	56                   	push   esi
100adf04:	57                   	push   edi
100adf05:	6a 01                	push   0x1
100adf07:	6a 00                	push   0x0
100adf09:	8b f1                	mov    esi,ecx
100adf0b:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100adf11:	8b 7d 1c             	mov    edi,DWORD PTR [ebp+0x1c]
100adf14:	83 c4 08             	add    esp,0x8
100adf17:	85 c0                	test   eax,eax
100adf19:	0f 84 cb 00 00 00    	je     0x100adfea
100adf1f:	8b 86 ec 00 00 00    	mov    eax,DWORD PTR [esi+0xec]
100adf25:	83 e8 06             	sub    eax,0x6
100adf28:	74 38                	je     0x100adf62
100adf2a:	83 e8 01             	sub    eax,0x1
100adf2d:	0f 85 b7 00 00 00    	jne    0x100adfea
100adf33:	83 ec 08             	sub    esp,0x8
100adf36:	c7 44 24 04 00 00 c0 	mov    DWORD PTR [esp+0x4],0x3fc00000
100adf3d:	3f 
100adf3e:	c7 04 24 00 00 00 3f 	mov    DWORD PTR [esp],0x3f000000
100adf45:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100adf4b:	83 c4 04             	add    esp,0x4
100adf4e:	8d 47 14             	lea    eax,[edi+0x14]
100adf51:	d9 1c 24             	fstp   DWORD PTR [esp]
100adf54:	50                   	push   eax
100adf55:	e8 76 bb 06 00       	call   0x10119ad0
100adf5a:	83 c4 08             	add    esp,0x8
100adf5d:	e9 88 00 00 00       	jmp    0x100adfea
100adf62:	8d 47 14             	lea    eax,[edi+0x14]
100adf65:	50                   	push   eax
100adf66:	e8 25 c3 06 00       	call   0x1011a290
100adf6b:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100adf72:	51                   	push   ecx
100adf73:	c7 04 24 33 33 33 3f 	mov    DWORD PTR [esp],0x3f333333
100adf7a:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100adf80:	6a 01                	push   0x1
100adf82:	6a 00                	push   0x0
100adf84:	d9 5d 1c             	fstp   DWORD PTR [ebp+0x1c]
100adf87:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100adf8d:	83 c4 10             	add    esp,0x10
100adf90:	83 e8 00             	sub    eax,0x0
100adf93:	74 24                	je     0x100adfb9
100adf95:	83 e8 01             	sub    eax,0x1
100adf98:	75 50                	jne    0x100adfea
100adf9a:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
100adf9f:	6a 64                	push   0x64
100adfa1:	50                   	push   eax
100adfa2:	83 ec 08             	sub    esp,0x8
100adfa5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100adfac:	3f 
100adfad:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100adfb2:	68 64 56 1a 10       	push   0x101a5664
100adfb7:	eb 1e                	jmp    0x100adfd7
100adfb9:	f3 0f 10 45 1c       	movss  xmm0,DWORD PTR [ebp+0x1c]
100adfbe:	6a 64                	push   0x64
100adfc0:	6a 00                	push   0x0
100adfc2:	83 ec 08             	sub    esp,0x8
100adfc5:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100adfcc:	3f 
100adfcd:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100adfd2:	68 50 56 1a 10       	push   0x101a5650
100adfd7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100adfda:	6a 02                	push   0x2
100adfdc:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100adfe2:	e8 09 ea 04 00       	call   0x100fc9f0
100adfe7:	83 c4 1c             	add    esp,0x1c
100adfea:	8b 8e 18 01 00 00    	mov    ecx,DWORD PTR [esi+0x118]
100adff0:	85 c9                	test   ecx,ecx
100adff2:	74 22                	je     0x100ae016
100adff4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100adff9:	51                   	push   ecx
100adffa:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100ae001:	6a 03                	push   0x3
100ae003:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100ae009:	56                   	push   esi
100ae00a:	03 c1                	add    eax,ecx
100ae00c:	56                   	push   esi
100ae00d:	50                   	push   eax
100ae00e:	e8 dd 3f 05 00       	call   0x10101ff0
100ae013:	83 c4 14             	add    esp,0x14
100ae016:	ff 75 20             	push   DWORD PTR [ebp+0x20]
100ae019:	f3 0f 10 45 10       	movss  xmm0,DWORD PTR [ebp+0x10]
100ae01e:	57                   	push   edi
100ae01f:	83 ec 0c             	sub    esp,0xc
100ae022:	8b c4                	mov    eax,esp
100ae024:	51                   	push   ecx
100ae025:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100ae029:	8b ce                	mov    ecx,esi
100ae02b:	f3 0f 10 45 14       	movss  xmm0,DWORD PTR [ebp+0x14]
100ae030:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100ae035:	f3 0f 10 45 18       	movss  xmm0,DWORD PTR [ebp+0x18]
100ae03a:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100ae03f:	f3 0f 10 45 0c       	movss  xmm0,DWORD PTR [ebp+0xc]
100ae044:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
100ae049:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100ae04c:	e8 3f e3 fd ff       	call   0x1008c390
100ae051:	5f                   	pop    edi
100ae052:	5e                   	pop    esi
100ae053:	5d                   	pop    ebp
100ae054:	c2 1c 00             	ret    0x1c
