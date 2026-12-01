
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10041a90 <.text+0x40a90>:
10041a90:	55                   	push   ebp
10041a91:	8b ec                	mov    ebp,esp
10041a93:	53                   	push   ebx
10041a94:	56                   	push   esi
10041a95:	57                   	push   edi
10041a96:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
10041a99:	8b f1                	mov    esi,ecx
10041a9b:	83 3f 5c             	cmp    DWORD PTR [edi],0x5c
10041a9e:	75 72                	jne    0x10041b12
10041aa0:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
10041aa6:	e8 d5 5c fd ff       	call   0x10017780
10041aab:	85 c0                	test   eax,eax
10041aad:	74 63                	je     0x10041b12
10041aaf:	8d 8e 84 01 00 00    	lea    ecx,[esi+0x184]
10041ab5:	e8 e6 5c fd ff       	call   0x100177a0
10041aba:	8b c8                	mov    ecx,eax
10041abc:	8b 10                	mov    edx,DWORD PTR [eax]
10041abe:	ff 92 bc 00 00 00    	call   DWORD PTR [edx+0xbc]
10041ac4:	85 c0                	test   eax,eax
10041ac6:	74 4a                	je     0x10041b12
10041ac8:	8b 86 f4 02 00 00    	mov    eax,DWORD PTR [esi+0x2f4]
10041ace:	83 ec 0c             	sub    esp,0xc
10041ad1:	8b cc                	mov    ecx,esp
10041ad3:	89 01                	mov    DWORD PTR [ecx],eax
10041ad5:	8b 86 f8 02 00 00    	mov    eax,DWORD PTR [esi+0x2f8]
10041adb:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
10041ade:	8b 86 fc 02 00 00    	mov    eax,DWORD PTR [esi+0x2fc]
10041ae4:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
10041ae7:	8b ce                	mov    ecx,esi
10041ae9:	e8 02 e6 07 00       	call   0x100c00f0
10041aee:	8b 06                	mov    eax,DWORD PTR [esi]
10041af0:	8b ce                	mov    ecx,esi
10041af2:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10041af8:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10041afb:	8b ce                	mov    ecx,esi
10041afd:	8b 16                	mov    edx,DWORD PTR [esi]
10041aff:	f3 0f 2c 80 b0 00 00 	cvttss2si eax,DWORD PTR [eax+0xb0]
10041b06:	00 
10041b07:	50                   	push   eax
10041b08:	8b 82 30 01 00 00    	mov    eax,DWORD PTR [edx+0x130]
10041b0e:	ff d0                	call   eax
10041b10:	dd d8                	fstp   st(0)
10041b12:	57                   	push   edi
10041b13:	8b ce                	mov    ecx,esi
10041b15:	e8 d6 97 fc ff       	call   0x1000b2f0
10041b1a:	5f                   	pop    edi
10041b1b:	5e                   	pop    esi
10041b1c:	5b                   	pop    ebx
10041b1d:	5d                   	pop    ebp
10041b1e:	c2 04 00             	ret    0x4
