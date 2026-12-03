
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1004e5b0 <.text+0x4d5b0>:
1004e5b0:	55                   	push   ebp
1004e5b1:	8b ec                	mov    ebp,esp
1004e5b3:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
1004e5b8:	56                   	push   esi
1004e5b9:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1004e5bc:	8b 40 24             	mov    eax,DWORD PTR [eax+0x24]
1004e5bf:	ff 76 30             	push   DWORD PTR [esi+0x30]
1004e5c2:	ff d0                	call   eax
1004e5c4:	83 c4 04             	add    esp,0x4
1004e5c7:	83 7e 0c 00          	cmp    DWORD PTR [esi+0xc],0x0
1004e5cb:	75 1a                	jne    0x1004e5e7
1004e5cd:	85 c0                	test   eax,eax
1004e5cf:	74 16                	je     0x1004e5e7
1004e5d1:	83 78 60 04          	cmp    DWORD PTR [eax+0x60],0x4
1004e5d5:	75 10                	jne    0x1004e5e7
1004e5d7:	50                   	push   eax
1004e5d8:	e8 53 ff ff ff       	call   0x1004e530
1004e5dd:	50                   	push   eax
1004e5de:	56                   	push   esi
1004e5df:	e8 ac 02 00 00       	call   0x1004e890
1004e5e4:	83 c4 0c             	add    esp,0xc
1004e5e7:	5e                   	pop    esi
1004e5e8:	5d                   	pop    ebp
1004e5e9:	c3                   	ret
