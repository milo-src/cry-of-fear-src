
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100408d0 <.text+0x3f8d0>:
100408d0:	56                   	push   esi
100408d1:	8b f1                	mov    esi,ecx
100408d3:	8b 86 24 02 00 00    	mov    eax,DWORD PTR [esi+0x224]
100408d9:	83 e8 02             	sub    eax,0x2
100408dc:	75 78                	jne    0x10040956
100408de:	8b 86 80 01 00 00    	mov    eax,DWORD PTR [esi+0x180]
100408e4:	a9 00 00 11 00       	test   eax,0x110000
100408e9:	74 06                	je     0x100408f1
100408eb:	5e                   	pop    esi
100408ec:	e9 ff a2 fc ff       	jmp    0x1000abf0
100408f1:	a8 30                	test   al,0x30
100408f3:	75 61                	jne    0x10040956
100408f5:	8b 16                	mov    edx,DWORD PTR [esi]
100408f7:	8d 86 f4 02 00 00    	lea    eax,[esi+0x2f4]
100408fd:	50                   	push   eax
100408fe:	ff 92 50 01 00 00    	call   DWORD PTR [edx+0x150]
10040904:	85 c0                	test   eax,eax
10040906:	74 4e                	je     0x10040956
10040908:	f7 86 80 01 00 00 00 	test   DWORD PTR [esi+0x180],0x20000
1004090f:	00 02 00 
10040912:	74 42                	je     0x10040956
10040914:	8b 06                	mov    eax,DWORD PTR [esi]
10040916:	8b ce                	mov    ecx,esi
10040918:	ff 90 ec 01 00 00    	call   DWORD PTR [eax+0x1ec]
1004091e:	85 c0                	test   eax,eax
10040920:	74 34                	je     0x10040956
10040922:	8b 08                	mov    ecx,DWORD PTR [eax]
10040924:	83 ec 0c             	sub    esp,0xc
10040927:	8b d4                	mov    edx,esp
10040929:	89 0a                	mov    DWORD PTR [edx],ecx
1004092b:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
1004092e:	89 4a 04             	mov    DWORD PTR [edx+0x4],ecx
10040931:	8b ce                	mov    ecx,esi
10040933:	8b 40 08             	mov    eax,DWORD PTR [eax+0x8]
10040936:	89 42 08             	mov    DWORD PTR [edx+0x8],eax
10040939:	e8 b2 f7 07 00       	call   0x100c00f0
1004093e:	8b 06                	mov    eax,DWORD PTR [esi]
10040940:	8b ce                	mov    ecx,esi
10040942:	ff 90 c0 01 00 00    	call   DWORD PTR [eax+0x1c0]
10040948:	8b 06                	mov    eax,DWORD PTR [esi]
1004094a:	8b ce                	mov    ecx,esi
1004094c:	6a 05                	push   0x5
1004094e:	ff 90 8c 01 00 00    	call   DWORD PTR [eax+0x18c]
10040954:	5e                   	pop    esi
10040955:	c3                   	ret
10040956:	8b ce                	mov    ecx,esi
10040958:	5e                   	pop    esi
10040959:	e9 92 a2 fc ff       	jmp    0x1000abf0
