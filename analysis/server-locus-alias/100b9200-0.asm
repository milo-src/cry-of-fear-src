
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b9200 <.text+0xb8200>:
100b9200:	55                   	push   ebp
100b9201:	8b ec                	mov    ebp,esp
100b9203:	53                   	push   ebx
100b9204:	57                   	push   edi
100b9205:	8d b9 e0 00 00 00    	lea    edi,[ecx+0xe0]
100b920b:	8b cf                	mov    ecx,edi
100b920d:	e8 6e e5 f5 ff       	call   0x10017780
100b9212:	85 c0                	test   eax,eax
100b9214:	74 44                	je     0x100b925a
100b9216:	8b 5d 08             	mov    ebx,DWORD PTR [ebp+0x8]
100b9219:	85 db                	test   ebx,ebx
100b921b:	74 30                	je     0x100b924d
100b921d:	56                   	push   esi
100b921e:	8b cf                	mov    ecx,edi
100b9220:	e8 7b e5 f5 ff       	call   0x100177a0
100b9225:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100b9228:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100b922e:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100b9234:	8b 53 04             	mov    edx,DWORD PTR [ebx+0x4]
100b9237:	8b f0                	mov    esi,eax
100b9239:	ff b2 0c 02 00 00    	push   DWORD PTR [edx+0x20c]
100b923f:	ff 15 60 30 22 10    	call   DWORD PTR ds:0x10223060
100b9245:	83 c4 08             	add    esp,0x8
100b9248:	3b f0                	cmp    esi,eax
100b924a:	5e                   	pop    esi
100b924b:	7e 0d                	jle    0x100b925a
100b924d:	8b cf                	mov    ecx,edi
100b924f:	e8 3c e5 f5 ff       	call   0x10017790
100b9254:	5f                   	pop    edi
100b9255:	5b                   	pop    ebx
100b9256:	5d                   	pop    ebp
100b9257:	c2 04 00             	ret    0x4
100b925a:	5f                   	pop    edi
100b925b:	33 c0                	xor    eax,eax
100b925d:	5b                   	pop    ebx
100b925e:	5d                   	pop    ebp
100b925f:	c2 04 00             	ret    0x4
