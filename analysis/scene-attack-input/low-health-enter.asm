
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100ef966 <.text+0xee966>:
100ef966:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ef969:	f3 0f 10 05 30 b1 1b 	movss  xmm0,DWORD PTR ds:0x101bb130
100ef970:	10 
100ef971:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
100ef978:	0f 86 82 01 00 00    	jbe    0x100efb00
100ef97e:	80 be 35 04 00 00 00 	cmp    BYTE PTR [esi+0x435],0x0
100ef985:	0f 85 75 01 00 00    	jne    0x100efb00
100ef98b:	8d 8e 90 03 00 00    	lea    ecx,[esi+0x390]
100ef991:	e8 ea 7d f2 ff       	call   0x10017780
100ef996:	85 c0                	test   eax,eax
100ef998:	74 1b                	je     0x100ef9b5
100ef99a:	8d 8e 90 03 00 00    	lea    ecx,[esi+0x390]
100ef9a0:	e8 fb 7d f2 ff       	call   0x100177a0
100ef9a5:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100ef9a8:	83 b8 4c 02 00 00 01 	cmp    DWORD PTR [eax+0x24c],0x1
100ef9af:	0f 84 8c 01 00 00    	je     0x100efb41
100ef9b5:	80 be 3c 04 00 00 00 	cmp    BYTE PTR [esi+0x43c],0x0
100ef9bc:	75 38                	jne    0x100ef9f6
100ef9be:	c6 86 3c 04 00 00 01 	mov    BYTE PTR [esi+0x43c],0x1
100ef9c5:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100ef9cb:	85 c9                	test   ecx,ecx
100ef9cd:	74 27                	je     0x100ef9f6
100ef9cf:	8b 01                	mov    eax,DWORD PTR [ecx]
100ef9d1:	8b 40 20             	mov    eax,DWORD PTR [eax+0x20]
100ef9d4:	ff d0                	call   eax
100ef9d6:	85 c0                	test   eax,eax
100ef9d8:	75 1c                	jne    0x100ef9f6
100ef9da:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100ef9dd:	68 f4 e9 1b 10       	push   0x101be9f4
100ef9e2:	68 70 14 1a 10       	push   0x101a1470
100ef9e7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100ef9ed:	ff 15 28 31 22 10    	call   DWORD PTR ds:0x10223128
100ef9f3:	83 c4 0c             	add    esp,0xc
