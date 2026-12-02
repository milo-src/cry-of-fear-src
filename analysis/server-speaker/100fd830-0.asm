
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100fd830 <.text+0xfc830>:
100fd830:	57                   	push   edi
100fd831:	8b f9                	mov    edi,ecx
100fd833:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100fd836:	f6 80 a4 01 00 00 01 	test   BYTE PTR [eax+0x1a4],0x1
100fd83d:	75 27                	jne    0x100fd866
100fd83f:	56                   	push   esi
100fd840:	8b 37                	mov    esi,DWORD PTR [edi]
100fd842:	83 ec 08             	sub    esp,0x8
100fd845:	c7 44 24 04 00 00 70 	mov    DWORD PTR [esp+0x4],0x41700000
100fd84c:	41 
100fd84d:	c7 04 24 00 00 a0 40 	mov    DWORD PTR [esp],0x40a00000
100fd854:	ff 15 b4 30 22 10    	call   DWORD PTR ds:0x102230b4
100fd85a:	83 c4 04             	add    esp,0x4
100fd85d:	8b cf                	mov    ecx,edi
100fd85f:	d9 1c 24             	fstp   DWORD PTR [esp]
100fd862:	ff 56 08             	call   DWORD PTR [esi+0x8]
100fd865:	5e                   	pop    esi
100fd866:	5f                   	pop    edi
100fd867:	c3                   	ret
