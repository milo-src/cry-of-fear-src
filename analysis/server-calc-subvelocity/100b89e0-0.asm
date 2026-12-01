
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b89e0 <.text+0xb79e0>:
100b89e0:	55                   	push   ebp
100b89e1:	8b ec                	mov    ebp,esp
100b89e3:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100b89e8:	83 ec 18             	sub    esp,0x18
100b89eb:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
100b89f1:	56                   	push   esi
100b89f2:	57                   	push   edi
100b89f3:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100b89f6:	8b f9                	mov    edi,ecx
100b89f8:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
100b89fb:	03 82 d4 01 00 00    	add    eax,DWORD PTR [edx+0x1d4]
100b8a01:	50                   	push   eax
100b8a02:	6a 00                	push   0x0
100b8a04:	e8 f7 fa 05 00       	call   0x10118500
100b8a09:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100b8a0c:	83 c4 0c             	add    esp,0xc
100b8a0f:	8b f0                	mov    esi,eax
100b8a11:	8b 89 88 01 00 00    	mov    ecx,DWORD PTR [ecx+0x188]
100b8a17:	49                   	dec    ecx
100b8a18:	83 f9 07             	cmp    ecx,0x7
100b8a1b:	0f 87 d2 00 00 00    	ja     0x100b8af3
100b8a21:	ff 24 8d 24 8b 0b 10 	jmp    DWORD PTR [ecx*4+0x100b8b24]
100b8a28:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100b8a2b:	83 ec 0c             	sub    esp,0xc
100b8a2e:	8b cc                	mov    ecx,esp
100b8a30:	8b 42 50             	mov    eax,DWORD PTR [edx+0x50]
100b8a33:	89 01                	mov    DWORD PTR [ecx],eax
100b8a35:	8b 42 54             	mov    eax,DWORD PTR [edx+0x54]
100b8a38:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100b8a3b:	8b 42 58             	mov    eax,DWORD PTR [edx+0x58]
100b8a3e:	56                   	push   esi
100b8a3f:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b8a42:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100b8a45:	8b cf                	mov    ecx,edi
100b8a47:	56                   	push   esi
100b8a48:	e8 53 07 00 00       	call   0x100b91a0
100b8a4d:	8b c6                	mov    eax,esi
100b8a4f:	5f                   	pop    edi
100b8a50:	5e                   	pop    esi
100b8a51:	8b e5                	mov    esp,ebp
100b8a53:	5d                   	pop    ebp
100b8a54:	c2 08 00             	ret    0x8
100b8a57:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100b8a5a:	83 ec 0c             	sub    esp,0xc
100b8a5d:	8b cc                	mov    ecx,esp
100b8a5f:	8b 42 74             	mov    eax,DWORD PTR [edx+0x74]
100b8a62:	89 01                	mov    DWORD PTR [ecx],eax
100b8a64:	8b 42 78             	mov    eax,DWORD PTR [edx+0x78]
100b8a67:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100b8a6a:	8b 42 7c             	mov    eax,DWORD PTR [edx+0x7c]
100b8a6d:	56                   	push   esi
100b8a6e:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b8a71:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100b8a74:	8b cf                	mov    ecx,edi
100b8a76:	56                   	push   esi
100b8a77:	e8 24 07 00 00       	call   0x100b91a0
100b8a7c:	8b c6                	mov    eax,esi
100b8a7e:	5f                   	pop    edi
100b8a7f:	5e                   	pop    esi
100b8a80:	8b e5                	mov    esp,ebp
100b8a82:	5d                   	pop    ebp
100b8a83:	c2 08 00             	ret    0x8
100b8a86:	8d 45 f4             	lea    eax,[ebp-0xc]
100b8a89:	50                   	push   eax
100b8a8a:	8d 45 e8             	lea    eax,[ebp-0x18]
100b8a8d:	50                   	push   eax
100b8a8e:	6a 00                	push   0x0
100b8a90:	8b ce                	mov    ecx,esi
100b8a92:	e8 29 5d f5 ff       	call   0x1000e7c0
100b8a97:	f3 0f 10 45 f4       	movss  xmm0,DWORD PTR [ebp-0xc]
100b8a9c:	83 ec 0c             	sub    esp,0xc
100b8a9f:	8b c4                	mov    eax,esp
100b8aa1:	8b cf                	mov    ecx,edi
100b8aa3:	56                   	push   esi
100b8aa4:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b8aa7:	f3 0f 11 00          	movss  DWORD PTR [eax],xmm0
100b8aab:	f3 0f 10 45 f8       	movss  xmm0,DWORD PTR [ebp-0x8]
100b8ab0:	f3 0f 11 40 04       	movss  DWORD PTR [eax+0x4],xmm0
100b8ab5:	f3 0f 10 45 fc       	movss  xmm0,DWORD PTR [ebp-0x4]
100b8aba:	56                   	push   esi
100b8abb:	f3 0f 11 40 08       	movss  DWORD PTR [eax+0x8],xmm0
100b8ac0:	e8 db 06 00 00       	call   0x100b91a0
100b8ac5:	8b c6                	mov    eax,esi
100b8ac7:	5f                   	pop    edi
100b8ac8:	5e                   	pop    esi
100b8ac9:	8b e5                	mov    esp,ebp
100b8acb:	5d                   	pop    ebp
100b8acc:	c2 08 00             	ret    0x8
100b8acf:	8d 45 f4             	lea    eax,[ebp-0xc]
100b8ad2:	50                   	push   eax
100b8ad3:	8d 45 e8             	lea    eax,[ebp-0x18]
100b8ad6:	50                   	push   eax
100b8ad7:	6a 01                	push   0x1
100b8ad9:	eb b5                	jmp    0x100b8a90
100b8adb:	8d 45 f4             	lea    eax,[ebp-0xc]
100b8ade:	50                   	push   eax
100b8adf:	8d 45 e8             	lea    eax,[ebp-0x18]
100b8ae2:	50                   	push   eax
100b8ae3:	6a 02                	push   0x2
100b8ae5:	eb a9                	jmp    0x100b8a90
100b8ae7:	8d 45 f4             	lea    eax,[ebp-0xc]
100b8aea:	50                   	push   eax
100b8aeb:	8d 45 e8             	lea    eax,[ebp-0x18]
100b8aee:	50                   	push   eax
100b8aef:	6a 03                	push   0x3
100b8af1:	eb 9d                	jmp    0x100b8a90
100b8af3:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
100b8af6:	83 ec 0c             	sub    esp,0xc
100b8af9:	8b cc                	mov    ecx,esp
100b8afb:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
100b8afe:	89 01                	mov    DWORD PTR [ecx],eax
100b8b00:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
100b8b03:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100b8b06:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100b8b09:	56                   	push   esi
100b8b0a:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100b8b0d:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100b8b10:	8b cf                	mov    ecx,edi
100b8b12:	56                   	push   esi
100b8b13:	e8 08 05 00 00       	call   0x100b9020
100b8b18:	5f                   	pop    edi
100b8b19:	8b c6                	mov    eax,esi
100b8b1b:	5e                   	pop    esi
100b8b1c:	8b e5                	mov    esp,ebp
100b8b1e:	5d                   	pop    ebp
100b8b1f:	c2 08 00             	ret    0x8
