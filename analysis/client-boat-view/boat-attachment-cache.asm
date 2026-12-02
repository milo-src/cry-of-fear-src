
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1008d8cc <.text+0x8c8cc>:
1008d8cc:	a1 bc 2b 54 10       	mov    eax,ds:0x10542bbc
1008d8d1:	85 c0                	test   eax,eax
1008d8d3:	74 3d                	je     0x1008d912
1008d8d5:	8b 4f 30             	mov    ecx,DWORD PTR [edi+0x30]
1008d8d8:	3b c8                	cmp    ecx,eax
1008d8da:	75 36                	jne    0x1008d912
1008d8dc:	f3 0f 10 81 60 0b 00 	movss  xmm0,DWORD PTR [ecx+0xb60]
1008d8e3:	00 
1008d8e4:	f3 0f 11 05 d0 58 54 	movss  DWORD PTR ds:0x105458d0,xmm0
1008d8eb:	10 
1008d8ec:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008d8ef:	f3 0f 10 80 64 0b 00 	movss  xmm0,DWORD PTR [eax+0xb64]
1008d8f6:	00 
1008d8f7:	f3 0f 11 05 d4 58 54 	movss  DWORD PTR ds:0x105458d4,xmm0
1008d8fe:	10 
1008d8ff:	8b 47 30             	mov    eax,DWORD PTR [edi+0x30]
1008d902:	f3 0f 10 80 68 0b 00 	movss  xmm0,DWORD PTR [eax+0xb68]
1008d909:	00 
1008d90a:	f3 0f 11 05 d8 58 54 	movss  DWORD PTR ds:0x105458d8,xmm0
1008d911:	10 
