
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1006f110 <.text+0x6e110>:
1006f110:	55                   	push   ebp
1006f111:	8b ec                	mov    ebp,esp
1006f113:	83 ec 08             	sub    esp,0x8
1006f116:	53                   	push   ebx
1006f117:	8b 1d 18 a3 13 10    	mov    ebx,DWORD PTR ds:0x1013a318
1006f11d:	56                   	push   esi
1006f11e:	57                   	push   edi
1006f11f:	ff d3                	call   ebx
1006f121:	85 c0                	test   eax,eax
1006f123:	74 49                	je     0x1006f16e
1006f125:	ff d3                	call   ebx
1006f127:	8b c8                	mov    ecx,eax
1006f129:	8b 10                	mov    edx,DWORD PTR [eax]
1006f12b:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
1006f12e:	8b f8                	mov    edi,eax
1006f130:	ff d3                	call   ebx
1006f132:	8b c8                	mov    ecx,eax
1006f134:	8b 10                	mov    edx,DWORD PTR [eax]
1006f136:	ff 52 2c             	call   DWORD PTR [edx+0x2c]
1006f139:	85 c0                	test   eax,eax
1006f13b:	7e 31                	jle    0x1006f16e
1006f13d:	33 f6                	xor    esi,esi
1006f13f:	85 ff                	test   edi,edi
1006f141:	7e 2b                	jle    0x1006f16e
1006f143:	ff d3                	call   ebx
1006f145:	56                   	push   esi
1006f146:	8d 4d f8             	lea    ecx,[ebp-0x8]
1006f149:	51                   	push   ecx
1006f14a:	8b 10                	mov    edx,DWORD PTR [eax]
1006f14c:	8b c8                	mov    ecx,eax
1006f14e:	ff 52 30             	call   DWORD PTR [edx+0x30]
1006f151:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
1006f154:	25 00 00 f0 00       	and    eax,0xf00000
1006f159:	3d 00 00 70 00       	cmp    eax,0x700000
1006f15e:	75 09                	jne    0x1006f169
1006f160:	81 7d f8 0a ae 46 00 	cmp    DWORD PTR [ebp-0x8],0x46ae0a
1006f167:	74 0e                	je     0x1006f177
1006f169:	46                   	inc    esi
1006f16a:	3b f7                	cmp    esi,edi
1006f16c:	7c d5                	jl     0x1006f143
1006f16e:	5f                   	pop    edi
1006f16f:	5e                   	pop    esi
1006f170:	33 c0                	xor    eax,eax
1006f172:	5b                   	pop    ebx
1006f173:	8b e5                	mov    esp,ebp
1006f175:	5d                   	pop    ebp
1006f176:	c3                   	ret
1006f177:	5f                   	pop    edi
1006f178:	5e                   	pop    esi
1006f179:	b8 01 00 00 00       	mov    eax,0x1
1006f17e:	5b                   	pop    ebx
1006f17f:	8b e5                	mov    esp,ebp
1006f181:	5d                   	pop    ebp
1006f182:	c3                   	ret
