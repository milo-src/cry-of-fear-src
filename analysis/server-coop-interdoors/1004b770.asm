
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1004b770 <.text+0x4a770>:
1004b770:	56                   	push   esi
1004b771:	57                   	push   edi
1004b772:	8b f9                	mov    edi,ecx
1004b774:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
1004b777:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1004b77d:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
1004b783:	8b f0                	mov    esi,eax
1004b785:	83 c4 04             	add    esp,0x4
1004b788:	85 f6                	test   esi,esi
1004b78a:	75 13                	jne    0x1004b79f
1004b78c:	68 5c 61 1a 10       	push   0x101a615c
1004b791:	6a 01                	push   0x1
1004b793:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
1004b799:	83 c4 08             	add    esp,0x8
1004b79c:	5f                   	pop    edi
1004b79d:	5e                   	pop    esi
1004b79e:	c3                   	ret
1004b79f:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
1004b7a2:	8d 46 6c             	lea    eax,[esi+0x6c]
1004b7a5:	69 8a 2c 01 00 00 b0 	imul   ecx,DWORD PTR [edx+0x12c],0xb0
1004b7ac:	00 00 00 
1004b7af:	03 8e a8 00 00 00    	add    ecx,DWORD PTR [esi+0xa8]
1004b7b5:	03 c1                	add    eax,ecx
1004b7b7:	50                   	push   eax
1004b7b8:	8d 46 60             	lea    eax,[esi+0x60]
1004b7bb:	03 c1                	add    eax,ecx
1004b7bd:	50                   	push   eax
1004b7be:	52                   	push   edx
1004b7bf:	e8 6c e8 0c 00       	call   0x1011a030
1004b7c4:	83 c4 0c             	add    esp,0xc
1004b7c7:	5f                   	pop    edi
1004b7c8:	5e                   	pop    esi
1004b7c9:	c3                   	ret
