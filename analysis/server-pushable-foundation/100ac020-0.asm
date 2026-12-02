
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ac020 <.text+0xab020>:
100ac020:	55                   	push   ebp
100ac021:	8b ec                	mov    ebp,esp
100ac023:	56                   	push   esi
100ac024:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
100ac027:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100ac02a:	85 f6                	test   esi,esi
100ac02c:	75 13                	jne    0x100ac041
100ac02e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
100ac034:	85 c0                	test   eax,eax
100ac036:	74 06                	je     0x100ac03e
100ac038:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
100ac03e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
100ac041:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
100ac047:	85 c9                	test   ecx,ecx
100ac049:	74 07                	je     0x100ac052
100ac04b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
100ac04e:	85 c0                	test   eax,eax
100ac050:	75 27                	jne    0x100ac079
100ac052:	68 28 01 00 00       	push   0x128
100ac057:	51                   	push   ecx
100ac058:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
100ac05e:	83 c4 08             	add    esp,0x8
100ac061:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100ac064:	85 c0                	test   eax,eax
100ac066:	74 0c                	je     0x100ac074
100ac068:	c7 00 ec b3 1c 10    	mov    DWORD PTR [eax],0x101cb3ec
100ac06e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100ac071:	5e                   	pop    esi
100ac072:	5d                   	pop    ebp
100ac073:	c3                   	ret
100ac074:	33 c0                	xor    eax,eax
100ac076:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100ac079:	5e                   	pop    esi
100ac07a:	5d                   	pop    ebp
100ac07b:	c3                   	ret
