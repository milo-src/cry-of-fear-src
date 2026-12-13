
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10067fa0 <.text+0x66fa0>:
10067fa0:	55                   	push   ebp
10067fa1:	8b ec                	mov    ebp,esp
10067fa3:	83 ec 0c             	sub    esp,0xc
10067fa6:	56                   	push   esi
10067fa7:	8b f1                	mov    esi,ecx
10067fa9:	51                   	push   ecx
10067faa:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
10067fb1:	8b 06                	mov    eax,DWORD PTR [esi]
10067fb3:	ff 50 08             	call   DWORD PTR [eax+0x8]
10067fb6:	8b 06                	mov    eax,DWORD PTR [esi]
10067fb8:	8b ce                	mov    ecx,esi
10067fba:	6a 00                	push   0x0
10067fbc:	6a 01                	push   0x1
10067fbe:	6a 11                	push   0x11
10067fc0:	c7 46 78 10 82 06 10 	mov    DWORD PTR [esi+0x78],0x10068210
10067fc7:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10067fcd:	6a 0f                	push   0xf
10067fcf:	6a 0a                	push   0xa
10067fd1:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
10067fd8:	00 00 00 
10067fdb:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10067fe1:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
10067fe7:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10067fed:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
10067ff4:	44 
10067ff5:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
10067ffc:	83 ec 08             	sub    esp,0x8
10067fff:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068002:	83 c0 08             	add    eax,0x8
10068005:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
1006800c:	42 
1006800d:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
10068014:	50                   	push   eax
10068015:	e8 c6 1d 0b 00       	call   0x10119de0
1006801a:	83 c4 14             	add    esp,0x14
1006801d:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
10068024:	8d 45 f4             	lea    eax,[ebp-0xc]
10068027:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1006802e:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10068035:	6a 00                	push   0x0
10068037:	6a 7d                	push   0x7d
10068039:	83 ec 08             	sub    esp,0x8
1006803c:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10068043:	00 
10068044:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
1006804b:	50                   	push   eax
1006804c:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
10068052:	e8 a9 1b 0b 00       	call   0x10119c00
10068057:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1006805d:	83 c4 18             	add    esp,0x18
10068060:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
10068065:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068068:	6a 00                	push   0x0
1006806a:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
10068071:	00 20 41 
10068074:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10068079:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1006807f:	51                   	push   ecx
10068080:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10068086:	e8 05 bd 08 00       	call   0x100f3d90
1006808b:	6a 02                	push   0x2
1006808d:	6a 00                	push   0x0
1006808f:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10068095:	83 c4 08             	add    esp,0x8
10068098:	83 e8 00             	sub    eax,0x0
1006809b:	74 43                	je     0x100680e0
1006809d:	83 e8 01             	sub    eax,0x1
100680a0:	74 21                	je     0x100680c3
100680a2:	83 e8 01             	sub    eax,0x1
100680a5:	75 6d                	jne    0x10068114
100680a7:	6a 64                	push   0x64
100680a9:	50                   	push   eax
100680aa:	83 ec 08             	sub    esp,0x8
100680ad:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100680b4:	3f 
100680b5:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100680bc:	68 0c eb 1a 10       	push   0x101aeb0c
100680c1:	eb 38                	jmp    0x100680fb
100680c3:	6a 64                	push   0x64
100680c5:	6a 00                	push   0x0
100680c7:	83 ec 08             	sub    esp,0x8
100680ca:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100680d1:	3f 
100680d2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100680d9:	68 e4 ea 1a 10       	push   0x101aeae4
100680de:	eb 1b                	jmp    0x100680fb
100680e0:	6a 64                	push   0x64
100680e2:	6a 00                	push   0x0
100680e4:	83 ec 08             	sub    esp,0x8
100680e7:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100680ee:	3f 
100680ef:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100680f6:	68 bc ea 1a 10       	push   0x101aeabc
100680fb:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
10068101:	6a 02                	push   0x2
10068103:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10068106:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
1006810c:	e8 df 48 09 00       	call   0x100fc9f0
10068111:	83 c4 1c             	add    esp,0x1c
10068114:	5e                   	pop    esi
10068115:	8b e5                	mov    esp,ebp
10068117:	5d                   	pop    ebp
10068118:	c3                   	ret
