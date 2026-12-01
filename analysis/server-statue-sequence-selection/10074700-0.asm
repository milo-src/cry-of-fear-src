
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074700 <.text+0x73700>:
10074700:	56                   	push   esi
10074701:	8b f1                	mov    esi,ecx
10074703:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
10074709:	83 f8 01             	cmp    eax,0x1
1007470c:	0f 84 af 00 00 00    	je     0x100747c1
10074712:	83 f8 02             	cmp    eax,0x2
10074715:	0f 84 a6 00 00 00    	je     0x100747c1
1007471b:	83 f8 04             	cmp    eax,0x4
1007471e:	0f 84 9d 00 00 00    	je     0x100747c1
10074724:	85 c0                	test   eax,eax
10074726:	74 51                	je     0x10074779
10074728:	83 f8 03             	cmp    eax,0x3
1007472b:	0f 85 8a 00 00 00    	jne    0x100747bb
10074731:	68 70 a9 1b 10       	push   0x101ba970
10074736:	e8 75 0c 00 00       	call   0x100753b0
1007473b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007473e:	6a 64                	push   0x64
10074740:	6a 00                	push   0x0
10074742:	83 ec 08             	sub    esp,0x8
10074745:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1007474c:	3f 
1007474d:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10074754:	68 10 a9 1b 10       	push   0x101ba910
10074759:	6a 04                	push   0x4
1007475b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10074761:	e8 8a 82 08 00       	call   0x100fc9f0
10074766:	83 c4 1c             	add    esp,0x1c
10074769:	c7 86 00 01 00 00 00 	mov    DWORD PTR [esi+0x100],0x0
10074770:	00 00 00 
10074773:	5e                   	pop    esi
10074774:	e9 b7 f8 ff ff       	jmp    0x10074030
10074779:	68 30 a9 1b 10       	push   0x101ba930
1007477e:	e8 2d 0c 00 00       	call   0x100753b0
10074783:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10074786:	6a 64                	push   0x64
10074788:	6a 00                	push   0x0
1007478a:	83 ec 08             	sub    esp,0x8
1007478d:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10074794:	3f 
10074795:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1007479c:	68 10 a9 1b 10       	push   0x101ba910
100747a1:	6a 04                	push   0x4
100747a3:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100747a9:	e8 42 82 08 00       	call   0x100fc9f0
100747ae:	c7 86 00 01 00 00 01 	mov    DWORD PTR [esi+0x100],0x1
100747b5:	00 00 00 
100747b8:	83 c4 1c             	add    esp,0x1c
100747bb:	5e                   	pop    esi
100747bc:	e9 6f f8 ff ff       	jmp    0x10074030
100747c1:	5e                   	pop    esi
100747c2:	c3                   	ret
