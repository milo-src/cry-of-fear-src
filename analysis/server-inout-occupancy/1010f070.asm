
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1010f070 <.text+0x10e070>:
1010f070:	53                   	push   ebx
1010f071:	56                   	push   esi
1010f072:	57                   	push   edi
1010f073:	8b f1                	mov    esi,ecx
1010f075:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1010f07b:	e8 00 87 f0 ff       	call   0x10017780
1010f080:	85 c0                	test   eax,eax
1010f082:	74 50                	je     0x1010f0d4
1010f084:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1010f08a:	e8 01 87 f0 ff       	call   0x10017790
1010f08f:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
1010f095:	50                   	push   eax
1010f096:	e8 e5 8c f0 ff       	call   0x10017d80
1010f09b:	85 c0                	test   eax,eax
1010f09d:	75 40                	jne    0x1010f0df
1010f09f:	8d 8e e4 00 00 00    	lea    ecx,[esi+0xe4]
1010f0a5:	e8 e6 86 f0 ff       	call   0x10017790
1010f0aa:	8b 8e dc 00 00 00    	mov    ecx,DWORD PTR [esi+0xdc]
1010f0b0:	50                   	push   eax
1010f0b1:	e8 0a be ff ff       	call   0x1010aec0
1010f0b6:	8b 06                	mov    eax,DWORD PTR [esi]
1010f0b8:	51                   	push   ecx
1010f0b9:	8b ce                	mov    ecx,esi
1010f0bb:	c7 46 78 e0 28 10 10 	mov    DWORD PTR [esi+0x78],0x101028e0
1010f0c2:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1010f0c9:	ff 50 08             	call   DWORD PTR [eax+0x8]
1010f0cc:	8b b6 e0 00 00 00    	mov    esi,DWORD PTR [esi+0xe0]
1010f0d2:	eb a1                	jmp    0x1010f075
1010f0d4:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
1010f0db:	74 13                	je     0x1010f0f0
1010f0dd:	eb d7                	jmp    0x1010f0b6
1010f0df:	8b 8e e0 00 00 00    	mov    ecx,DWORD PTR [esi+0xe0]
1010f0e5:	e8 86 ff ff ff       	call   0x1010f070
1010f0ea:	89 86 e0 00 00 00    	mov    DWORD PTR [esi+0xe0],eax
1010f0f0:	5f                   	pop    edi
1010f0f1:	8b c6                	mov    eax,esi
1010f0f3:	5e                   	pop    esi
1010f0f4:	5b                   	pop    ebx
1010f0f5:	c3                   	ret
