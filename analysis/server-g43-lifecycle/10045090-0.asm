
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10045090 <.text+0x44090>:
10045090:	55                   	push   ebp
10045091:	8b ec                	mov    ebp,esp
10045093:	83 ec 0c             	sub    esp,0xc
10045096:	56                   	push   esi
10045097:	8b f1                	mov    esi,ecx
10045099:	51                   	push   ecx
1004509a:	c7 04 24 00 00 80 40 	mov    DWORD PTR [esp],0x40800000
100450a1:	8b 06                	mov    eax,DWORD PTR [esi]
100450a3:	ff 50 08             	call   DWORD PTR [eax+0x8]
100450a6:	83 be e4 01 00 00 00 	cmp    DWORD PTR [esi+0x1e4],0x0
100450ad:	8b ce                	mov    ecx,esi
100450af:	8b 06                	mov    eax,DWORD PTR [esi]
100450b1:	6a 00                	push   0x0
100450b3:	c7 46 78 20 53 04 10 	mov    DWORD PTR [esi+0x78],0x10045320
100450ba:	6a 01                	push   0x1
100450bc:	74 04                	je     0x100450c2
100450be:	6a 24                	push   0x24
100450c0:	eb 02                	jmp    0x100450c4
100450c2:	6a 25                	push   0x25
100450c4:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
100450ca:	6a 0f                	push   0xf
100450cc:	6a 0a                	push   0xa
100450ce:	c7 86 48 01 00 00 00 	mov    DWORD PTR [esi+0x148],0x0
100450d5:	00 00 00 
100450d8:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
100450de:	89 86 44 01 00 00    	mov    DWORD PTR [esi+0x144],eax
100450e4:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100450ea:	c7 44 24 04 00 00 7a 	mov    DWORD PTR [esp+0x4],0x447a0000
100450f1:	44 
100450f2:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
100450f9:	83 ec 08             	sub    esp,0x8
100450fc:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100450ff:	83 c0 08             	add    eax,0x8
10045102:	c7 44 24 04 00 00 c8 	mov    DWORD PTR [esp+0x4],0x42c80000
10045109:	42 
1004510a:	c7 04 24 00 00 40 41 	mov    DWORD PTR [esp],0x41400000
10045111:	50                   	push   eax
10045112:	e8 c9 4c 0d 00       	call   0x10119de0
10045117:	83 c4 14             	add    esp,0x14
1004511a:	c7 45 f4 00 00 7f 43 	mov    DWORD PTR [ebp-0xc],0x437f0000
10045121:	8d 45 f4             	lea    eax,[ebp-0xc]
10045124:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [ebp-0x8],0x0
1004512b:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
10045132:	6a 00                	push   0x0
10045134:	6a 7d                	push   0x7d
10045136:	83 ec 08             	sub    esp,0x8
10045139:	c7 44 24 04 00 00 00 	mov    DWORD PTR [esp+0x4],0x0
10045140:	00 
10045141:	c7 04 24 00 00 00 40 	mov    DWORD PTR [esp],0x40000000
10045148:	50                   	push   eax
10045149:	ff b6 60 01 00 00    	push   DWORD PTR [esi+0x160]
1004514f:	e8 ac 4a 0d 00       	call   0x10119c00
10045154:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1004515a:	83 c4 18             	add    esp,0x18
1004515d:	b9 b4 ea 1a 10       	mov    ecx,0x101aeab4
10045162:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10045165:	6a 00                	push   0x0
10045167:	c7 80 60 02 00 00 00 	mov    DWORD PTR [eax+0x260],0x41200000
1004516e:	00 20 41 
10045171:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10045176:	2b 88 98 00 00 00    	sub    ecx,DWORD PTR [eax+0x98]
1004517c:	51                   	push   ecx
1004517d:	8b 8e 60 01 00 00    	mov    ecx,DWORD PTR [esi+0x160]
10045183:	e8 08 ec 0a 00       	call   0x100f3d90
10045188:	6a 02                	push   0x2
1004518a:	6a 00                	push   0x0
1004518c:	ff 15 b0 30 22 10    	call   DWORD PTR ds:0x102230b0
10045192:	83 c4 08             	add    esp,0x8
10045195:	83 e8 00             	sub    eax,0x0
10045198:	74 43                	je     0x100451dd
1004519a:	83 e8 01             	sub    eax,0x1
1004519d:	74 21                	je     0x100451c0
1004519f:	83 e8 01             	sub    eax,0x1
100451a2:	75 6d                	jne    0x10045211
100451a4:	6a 64                	push   0x64
100451a6:	50                   	push   eax
100451a7:	83 ec 08             	sub    esp,0x8
100451aa:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100451b1:	3f 
100451b2:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100451b9:	68 0c eb 1a 10       	push   0x101aeb0c
100451be:	eb 38                	jmp    0x100451f8
100451c0:	6a 64                	push   0x64
100451c2:	6a 00                	push   0x0
100451c4:	83 ec 08             	sub    esp,0x8
100451c7:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100451ce:	3f 
100451cf:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100451d6:	68 e4 ea 1a 10       	push   0x101aeae4
100451db:	eb 1b                	jmp    0x100451f8
100451dd:	6a 64                	push   0x64
100451df:	6a 00                	push   0x0
100451e1:	83 ec 08             	sub    esp,0x8
100451e4:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100451eb:	3f 
100451ec:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100451f3:	68 bc ea 1a 10       	push   0x101aeabc
100451f8:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
100451fe:	6a 02                	push   0x2
10045200:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10045203:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10045209:	e8 e2 77 0b 00       	call   0x100fc9f0
1004520e:	83 c4 1c             	add    esp,0x1c
10045211:	5e                   	pop    esi
10045212:	8b e5                	mov    esp,ebp
10045214:	5d                   	pop    ebp
10045215:	c3                   	ret
