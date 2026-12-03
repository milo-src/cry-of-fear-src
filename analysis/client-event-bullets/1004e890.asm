
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e890 <.text+0x4d890>:
1004e890:	55                   	push   ebp
1004e891:	8b ec                	mov    ebp,esp
1004e893:	a1 54 27 1b 10       	mov    eax,ds:0x101b2754
1004e898:	53                   	push   ebx
1004e899:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
1004e89c:	57                   	push   edi
1004e89d:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
1004e8a0:	8d 7b 14             	lea    edi,[ebx+0x14]
1004e8a3:	57                   	push   edi
1004e8a4:	ff d0                	call   eax
1004e8a6:	68 ff 7f 00 00       	push   0x7fff
1004e8ab:	6a 00                	push   0x0
1004e8ad:	ff 15 18 27 1b 10    	call   DWORD PTR ds:0x101b2718
1004e8b3:	8b c8                	mov    ecx,eax
1004e8b5:	83 c4 0c             	add    esp,0xc
1004e8b8:	81 f9 ff 3f 00 00    	cmp    ecx,0x3fff
1004e8be:	0f 8d c6 00 00 00    	jge    0x1004e98a
1004e8c4:	b8 67 66 66 66       	mov    eax,0x66666667
1004e8c9:	f7 e9                	imul   ecx
1004e8cb:	d1 fa                	sar    edx,1
1004e8cd:	8b c2                	mov    eax,edx
1004e8cf:	c1 e8 1f             	shr    eax,0x1f
1004e8d2:	03 c2                	add    eax,edx
1004e8d4:	8d 04 80             	lea    eax,[eax+eax*4]
1004e8d7:	2b c8                	sub    ecx,eax
1004e8d9:	83 f9 04             	cmp    ecx,0x4
1004e8dc:	0f 87 a8 00 00 00    	ja     0x1004e98a
1004e8e2:	ff 24 8d 40 ea 04 10 	jmp    DWORD PTR [ecx*4+0x1004ea40]
1004e8e9:	6a 64                	push   0x64
1004e8eb:	6a 00                	push   0x0
1004e8ed:	83 ec 08             	sub    esp,0x8
1004e8f0:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004e8f7:	3f 
1004e8f8:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004e8ff:	68 b0 98 14 10       	push   0x101498b0
1004e904:	eb 72                	jmp    0x1004e978
1004e906:	6a 64                	push   0x64
1004e908:	6a 00                	push   0x0
1004e90a:	83 ec 08             	sub    esp,0x8
1004e90d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004e914:	3f 
1004e915:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004e91c:	68 c4 98 14 10       	push   0x101498c4
1004e921:	eb 55                	jmp    0x1004e978
1004e923:	6a 64                	push   0x64
1004e925:	6a 00                	push   0x0
1004e927:	83 ec 08             	sub    esp,0x8
1004e92a:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004e931:	3f 
1004e932:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004e939:	68 d8 98 14 10       	push   0x101498d8
1004e93e:	eb 38                	jmp    0x1004e978
1004e940:	6a 64                	push   0x64
1004e942:	6a 00                	push   0x0
1004e944:	83 ec 08             	sub    esp,0x8
1004e947:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004e94e:	3f 
1004e94f:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004e956:	68 ec 98 14 10       	push   0x101498ec
1004e95b:	eb 1b                	jmp    0x1004e978
1004e95d:	6a 64                	push   0x64
1004e95f:	6a 00                	push   0x0
1004e961:	83 ec 08             	sub    esp,0x8
1004e964:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1004e96b:	3f 
1004e96c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1004e973:	68 00 99 14 10       	push   0x10149900
1004e978:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e97d:	6a 00                	push   0x0
1004e97f:	57                   	push   edi
1004e980:	6a ff                	push   0xffffffff
1004e982:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
1004e985:	ff d0                	call   eax
1004e987:	83 c4 20             	add    esp,0x20
1004e98a:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e98f:	ff 73 30             	push   DWORD PTR [ebx+0x30]
1004e992:	8b 40 24             	mov    eax,DWORD PTR [eax+0x24]
1004e995:	ff d0                	call   eax
1004e997:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
1004e99a:	83 c4 04             	add    esp,0x4
1004e99d:	85 c9                	test   ecx,ecx
1004e99f:	0f 84 94 00 00 00    	je     0x1004ea39
1004e9a5:	80 39 00             	cmp    BYTE PTR [ecx],0x0
1004e9a8:	0f 84 8b 00 00 00    	je     0x1004ea39
1004e9ae:	85 c0                	test   eax,eax
1004e9b0:	0f 84 83 00 00 00    	je     0x1004ea39
1004e9b6:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004e9ba:	74 06                	je     0x1004e9c2
1004e9bc:	83 78 7c 0d          	cmp    DWORD PTR [eax+0x7c],0xd
1004e9c0:	75 77                	jne    0x1004ea39
1004e9c2:	68 14 99 14 10       	push   0x10149914
1004e9c7:	ff 15 44 26 1b 10    	call   DWORD PTR ds:0x101b2644
1004e9cd:	d9 5d 08             	fstp   DWORD PTR [ebp+0x8]
1004e9d0:	f3 0f 10 45 08       	movss  xmm0,DWORD PTR [ebp+0x8]
1004e9d5:	83 c4 04             	add    esp,0x4
1004e9d8:	0f 2e 05 ec cc 13 10 	ucomiss xmm0,DWORD PTR ds:0x1013ccec
1004e9df:	9f                   	lahf
1004e9e0:	f6 c4 44             	test   ah,0x44
1004e9e3:	7b 44                	jnp    0x1004ea29
1004e9e5:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e9ea:	56                   	push   esi
1004e9eb:	8b 35 54 27 1b 10    	mov    esi,DWORD PTR ds:0x101b2754
1004e9f1:	6a 00                	push   0x0
1004e9f3:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
1004e9f6:	57                   	push   edi
1004e9f7:	6a 00                	push   0x0
1004e9f9:	53                   	push   ebx
1004e9fa:	ff d0                	call   eax
1004e9fc:	83 c4 04             	add    esp,0x4
1004e9ff:	50                   	push   eax
1004ea00:	a1 54 27 1b 10       	mov    eax,ds:0x101b2754
1004ea05:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1004ea08:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [eax+0xd0]
1004ea0e:	ff d0                	call   eax
1004ea10:	50                   	push   eax
1004ea11:	8b 86 cc 00 00 00    	mov    eax,DWORD PTR [esi+0xcc]
1004ea17:	ff d0                	call   eax
1004ea19:	83 c4 08             	add    esp,0x8
1004ea1c:	50                   	push   eax
1004ea1d:	8b 86 d4 00 00 00    	mov    eax,DWORD PTR [esi+0xd4]
1004ea23:	ff d0                	call   eax
1004ea25:	83 c4 14             	add    esp,0x14
1004ea28:	5e                   	pop    esi
1004ea29:	6a 00                	push   0x0
1004ea2b:	68 20 99 14 10       	push   0x10149920
1004ea30:	53                   	push   ebx
1004ea31:	e8 0a 93 00 00       	call   0x10057d40
1004ea36:	83 c4 0c             	add    esp,0xc
1004ea39:	5f                   	pop    edi
1004ea3a:	5b                   	pop    ebx
1004ea3b:	5d                   	pop    ebp
1004ea3c:	c3                   	ret
