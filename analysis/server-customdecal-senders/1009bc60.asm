
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009bc60 <.text+0x9ac60>:
1009bc60:	55                   	push   ebp
1009bc61:	8b ec                	mov    ebp,esp
1009bc63:	83 ec 50             	sub    esp,0x50
1009bc66:	56                   	push   esi
1009bc67:	8b f1                	mov    esi,ecx
1009bc69:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bc6c:	8b 80 10 01 00 00    	mov    eax,DWORD PTR [eax+0x110]
1009bc72:	85 c0                	test   eax,eax
1009bc74:	74 2d                	je     0x1009bca3
1009bc76:	83 f8 06             	cmp    eax,0x6
1009bc79:	7e 17                	jle    0x1009bc92
1009bc7b:	68 ac 30 1c 10       	push   0x101c30ac
1009bc80:	6a 01                	push   0x1
1009bc82:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1009bc88:	83 c4 08             	add    esp,0x8
1009bc8b:	5e                   	pop    esi
1009bc8c:	8b e5                	mov    esp,ebp
1009bc8e:	5d                   	pop    ebp
1009bc8f:	c2 04 00             	ret    0x4
1009bc92:	ff 75 08             	push   DWORD PTR [ebp+0x8]
1009bc95:	48                   	dec    eax
1009bc96:	50                   	push   eax
1009bc97:	e8 e4 cc ff ff       	call   0x10098980
1009bc9c:	5e                   	pop    esi
1009bc9d:	8b e5                	mov    esp,ebp
1009bc9f:	5d                   	pop    ebp
1009bca0:	c2 04 00             	ret    0x4
1009bca3:	53                   	push   ebx
1009bca4:	33 db                	xor    ebx,ebx
1009bca6:	57                   	push   edi
1009bca7:	8d 7b 0a             	lea    edi,[ebx+0xa]
1009bcaa:	66 0f 1f 44 00 00    	nop    WORD PTR [eax+eax*1+0x0]
1009bcb0:	f6 c3 01             	test   bl,0x1
1009bcb3:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
1009bcba:	b8 f6 ff ff ff       	mov    eax,0xfffffff6
1009bcbf:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1009bcc6:	0f 45 c7             	cmovne eax,edi
1009bcc9:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
1009bcd0:	8d 55 b0             	lea    edx,[ebp-0x50]
1009bcd3:	52                   	push   edx
1009bcd4:	66 0f 6e c0          	movd   xmm0,eax
1009bcd8:	8b c3                	mov    eax,ebx
1009bcda:	0f 5b c0             	cvtdq2ps xmm0,xmm0
1009bcdd:	d1 e8                	shr    eax,1
1009bcdf:	f3 0f 11 44 85 f4    	movss  DWORD PTR [ebp+eax*4-0xc],xmm0
1009bce5:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1009bce8:	f3 0f 10 50 0c       	movss  xmm2,DWORD PTR [eax+0xc]
1009bced:	8d 48 08             	lea    ecx,[eax+0x8]
1009bcf0:	f3 0f 10 49 08       	movss  xmm1,DWORD PTR [ecx+0x8]
1009bcf5:	f3 0f 10 01          	movss  xmm0,DWORD PTR [ecx]
1009bcf9:	f3 0f 58 55 f8       	addss  xmm2,DWORD PTR [ebp-0x8]
1009bcfe:	f3 0f 58 4d fc       	addss  xmm1,DWORD PTR [ebp-0x4]
1009bd03:	f3 0f 58 45 f4       	addss  xmm0,DWORD PTR [ebp-0xc]
1009bd08:	f3 0f 11 55 ec       	movss  DWORD PTR [ebp-0x14],xmm2
1009bd0d:	f3 0f 11 4d f0       	movss  DWORD PTR [ebp-0x10],xmm1
1009bd12:	f3 0f 11 45 e8       	movss  DWORD PTR [ebp-0x18],xmm0
1009bd17:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009bd1d:	8d 45 e8             	lea    eax,[ebp-0x18]
1009bd20:	6a 01                	push   0x1
1009bd22:	50                   	push   eax
1009bd23:	51                   	push   ecx
1009bd24:	e8 d7 ea 07 00       	call   0x1011a800
1009bd29:	f3 0f 10 45 c0       	movss  xmm0,DWORD PTR [ebp-0x40]
1009bd2e:	83 c4 14             	add    esp,0x14
1009bd31:	0f 2e 05 90 13 1a 10 	ucomiss xmm0,DWORD PTR ds:0x101a1390
1009bd38:	9f                   	lahf
1009bd39:	f6 c4 44             	test   ah,0x44
1009bd3c:	7b 15                	jnp    0x1009bd53
1009bd3e:	8b 45 e0             	mov    eax,DWORD PTR [ebp-0x20]
1009bd41:	85 c0                	test   eax,eax
1009bd43:	74 21                	je     0x1009bd66
1009bd45:	50                   	push   eax
1009bd46:	ff 15 64 30 22 10    	call   DWORD PTR ds:0x10223064
1009bd4c:	83 c4 04             	add    esp,0x4
1009bd4f:	85 c0                	test   eax,eax
1009bd51:	74 13                	je     0x1009bd66
1009bd53:	43                   	inc    ebx
1009bd54:	83 fb 06             	cmp    ebx,0x6
1009bd57:	0f 8c 53 ff ff ff    	jl     0x1009bcb0
1009bd5d:	5f                   	pop    edi
1009bd5e:	5b                   	pop    ebx
1009bd5f:	5e                   	pop    esi
1009bd60:	8b e5                	mov    esp,ebp
1009bd62:	5d                   	pop    ebp
1009bd63:	c2 04 00             	ret    0x4
1009bd66:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1009bd69:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1009bd6c:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1009bd72:	6a 00                	push   0x0
1009bd74:	ff 35 58 65 22 10    	push   DWORD PTR ds:0x10226558
1009bd7a:	6a 01                	push   0x1
1009bd7c:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1009bd82:	f3 0f 10 45 c4       	movss  xmm0,DWORD PTR [ebp-0x3c]
1009bd87:	83 c4 0c             	add    esp,0xc
1009bd8a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009bd8f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009bd95:	f3 0f 10 45 c8       	movss  xmm0,DWORD PTR [ebp-0x38]
1009bd9a:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009bd9f:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009bda5:	f3 0f 10 45 cc       	movss  xmm0,DWORD PTR [ebp-0x34]
1009bdaa:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009bdaf:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009bdb5:	f3 0f 10 45 d4       	movss  xmm0,DWORD PTR [ebp-0x2c]
1009bdba:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009bdbf:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009bdc5:	f3 0f 10 45 d8       	movss  xmm0,DWORD PTR [ebp-0x28]
1009bdca:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009bdcf:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009bdd5:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [ebp-0x24]
1009bdda:	f3 0f 11 04 24       	movss  DWORD PTR [esp],xmm0
1009bddf:	ff 15 1c 30 22 10    	call   DWORD PTR ds:0x1022301c
1009bde5:	6a 01                	push   0x1
1009bde7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
1009bded:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009bdf2:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009bdf5:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009bdfb:	03 81 d4 01 00 00    	add    eax,DWORD PTR [ecx+0x1d4]
1009be01:	50                   	push   eax
1009be02:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
1009be08:	83 c4 0c             	add    esp,0xc
1009be0b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1009be11:	5f                   	pop    edi
1009be12:	5b                   	pop    ebx
1009be13:	5e                   	pop    esi
1009be14:	8b e5                	mov    esp,ebp
1009be16:	5d                   	pop    ebp
1009be17:	c2 04 00             	ret    0x4
