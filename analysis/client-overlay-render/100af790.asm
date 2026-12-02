
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100afa3c <.text+0xaea3c>:
100afa3c:	85 c0                	test   eax,eax
100afa3e:	75 12                	jne    0x100afa52
100afa40:	e8 6b c0 fd ff       	call   0x1008bab0
100afa45:	85 c0                	test   eax,eax
100afa47:	74 09                	je     0x100afa52
100afa49:	83 3d b0 58 54 10 06 	cmp    DWORD PTR ds:0x105458b0,0x6
100afa50:	74 3b                	je     0x100afa8d
100afa52:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
100afa59:	75 3c                	jne    0x100afa97
100afa5b:	e8 50 c0 fd ff       	call   0x1008bab0
100afa60:	85 c0                	test   eax,eax
100afa62:	74 09                	je     0x100afa6d
100afa64:	83 3d b0 58 54 10 07 	cmp    DWORD PTR ds:0x105458b0,0x7
100afa6b:	74 20                	je     0x100afa8d
100afa6d:	83 be e0 00 00 00 00 	cmp    DWORD PTR [esi+0xe0],0x0
100afa74:	75 21                	jne    0x100afa97
100afa76:	e8 35 c0 fd ff       	call   0x1008bab0
100afa7b:	85 c0                	test   eax,eax
100afa7d:	74 18                	je     0x100afa97
100afa7f:	8b 86 b0 00 00 00    	mov    eax,DWORD PTR [esi+0xb0]
100afa85:	3b 86 ac 00 00 00    	cmp    eax,DWORD PTR [esi+0xac]
100afa8b:	7f 0a                	jg     0x100afa97
100afa8d:	c7 86 e0 00 00 00 01 	mov    DWORD PTR [esi+0xe0],0x1
100afa94:	00 00 00 
