
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100b91a0 <.text+0xb81a0>:
100b91a0:	55                   	push   ebp
100b91a1:	8b ec                	mov    ebp,esp
100b91a3:	57                   	push   edi
100b91a4:	8d 45 10             	lea    eax,[ebp+0x10]
100b91a7:	8b f9                	mov    edi,ecx
100b91a9:	50                   	push   eax
100b91aa:	e8 71 01 06 00       	call   0x10119320
100b91af:	8b 15 88 31 22 10    	mov    edx,DWORD PTR ds:0x10223188
100b91b5:	83 ec 08             	sub    esp,0x8
100b91b8:	8b cc                	mov    ecx,esp
100b91ba:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
100b91bd:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
100b91c0:	89 01                	mov    DWORD PTR [ecx],eax
100b91c2:	8b 42 2c             	mov    eax,DWORD PTR [edx+0x2c]
100b91c5:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100b91c8:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
100b91cb:	8b 42 30             	mov    eax,DWORD PTR [edx+0x30]
100b91ce:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
100b91d1:	8b cf                	mov    ecx,edi
100b91d3:	e8 48 fe ff ff       	call   0x100b9020
100b91d8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
100b91db:	5f                   	pop    edi
100b91dc:	5d                   	pop    ebp
100b91dd:	c2 14 00             	ret    0x14
