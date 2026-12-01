
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100758c0 <.text+0x748c0>:
100758c0:	55                   	push   ebp
100758c1:	8b ec                	mov    ebp,esp
100758c3:	83 ec 18             	sub    esp,0x18
100758c6:	56                   	push   esi
100758c7:	8b f1                	mov    esi,ecx
100758c9:	8b 06                	mov    eax,DWORD PTR [esi]
100758cb:	ff 50 30             	call   DWORD PTR [eax+0x30]
100758ce:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100758d1:	68 e8 a8 1b 10       	push   0x101ba8e8
100758d6:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100758dc:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
100758e2:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100758e5:	83 c0 08             	add    eax,0x8
100758e8:	50                   	push   eax
100758e9:	56                   	push   esi
100758ea:	e8 f1 46 0a 00       	call   0x10119fe0
100758ef:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100758f2:	c7 45 f4 00 00 80 41 	mov    DWORD PTR [ebp-0xc],0x41800000
100758f9:	c7 45 f8 00 00 80 41 	mov    DWORD PTR [ebp-0x8],0x41800000
10075900:	c7 45 fc 00 00 30 42 	mov    DWORD PTR [ebp-0x4],0x42300000
10075907:	c7 80 08 01 00 00 0d 	mov    DWORD PTR [eax+0x108],0xd
1007590e:	00 00 00 
10075911:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075914:	c7 45 e8 00 00 80 c1 	mov    DWORD PTR [ebp-0x18],0xc1800000
1007591b:	c7 45 ec 00 00 80 c1 	mov    DWORD PTR [ebp-0x14],0xc1800000
10075922:	c7 45 f0 00 00 30 c2 	mov    DWORD PTR [ebp-0x10],0xc2300000
10075929:	c7 80 0c 01 00 00 03 	mov    DWORD PTR [eax+0x10c],0x3
10075930:	00 00 00 
10075933:	8d 45 f4             	lea    eax,[ebp-0xc]
10075936:	50                   	push   eax
10075937:	8d 45 e8             	lea    eax,[ebp-0x18]
1007593a:	50                   	push   eax
1007593b:	ff 76 04             	push   DWORD PTR [esi+0x4]
1007593e:	e8 ed 46 0a 00       	call   0x1011a030
10075943:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10075946:	f3 0f 10 40 10       	movss  xmm0,DWORD PTR [eax+0x10]
1007594b:	f3 0f 58 05 90 13 1a 	addss  xmm0,DWORD PTR ds:0x101a1390
10075952:	10 
10075953:	f3 0f 11 40 10       	movss  DWORD PTR [eax+0x10],xmm0
10075958:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1007595b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10075961:	ff 15 b0 2f 22 10    	call   DWORD PTR ds:0x10222fb0
10075967:	8b 86 00 01 00 00    	mov    eax,DWORD PTR [esi+0x100]
1007596d:	83 c4 20             	add    esp,0x20
10075970:	83 f8 04             	cmp    eax,0x4
10075973:	77 5d                	ja     0x100759d2
10075975:	ff 24 85 d8 59 07 10 	jmp    DWORD PTR [eax*4+0x100759d8]
1007597c:	68 08 a9 1b 10       	push   0x101ba908
10075981:	eb 1a                	jmp    0x1007599d
10075983:	68 30 a9 1b 10       	push   0x101ba930
10075988:	eb 13                	jmp    0x1007599d
1007598a:	68 40 a9 1b 10       	push   0x101ba940
1007598f:	eb 0c                	jmp    0x1007599d
10075991:	68 50 a9 1b 10       	push   0x101ba950
10075996:	eb 05                	jmp    0x1007599d
10075998:	68 60 a9 1b 10       	push   0x101ba960
1007599d:	8b ce                	mov    ecx,esi
1007599f:	e8 0c fb ff ff       	call   0x100754b0
100759a4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100759a7:	6a 64                	push   0x64
100759a9:	6a 00                	push   0x0
100759ab:	83 ec 08             	sub    esp,0x8
100759ae:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
100759b5:	3f 
100759b6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
100759bd:	68 10 a9 1b 10       	push   0x101ba910
100759c2:	6a 04                	push   0x4
100759c4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100759ca:	e8 21 70 08 00       	call   0x100fc9f0
100759cf:	83 c4 1c             	add    esp,0x1c
100759d2:	5e                   	pop    esi
100759d3:	8b e5                	mov    esp,ebp
100759d5:	5d                   	pop    ebp
100759d6:	c3                   	ret
