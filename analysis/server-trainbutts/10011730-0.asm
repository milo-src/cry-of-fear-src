
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10011730 <.text+0x10730>:
10011730:	56                   	push   esi
10011731:	57                   	push   edi
10011732:	8b f9                	mov    edi,ecx
10011734:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10011737:	c7 80 08 01 00 00 07 	mov    DWORD PTR [eax+0x108],0x7
1001173e:	00 00 00 
10011741:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10011744:	c7 80 0c 01 00 00 00 	mov    DWORD PTR [eax+0x10c],0x0
1001174b:	00 00 00 
1001174e:	8b 77 04             	mov    esi,DWORD PTR [edi+0x4]
10011751:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10011756:	8b 96 b8 00 00 00    	mov    edx,DWORD PTR [esi+0xb8]
1001175c:	03 90 98 00 00 00    	add    edx,DWORD PTR [eax+0x98]
10011762:	52                   	push   edx
10011763:	ff b6 0c 02 00 00    	push   DWORD PTR [esi+0x20c]
10011769:	ff 15 50 2f 22 10    	call   DWORD PTR ds:0x10222f50
1001176f:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10011772:	8d 81 e8 00 00 00    	lea    eax,[ecx+0xe8]
10011778:	50                   	push   eax
10011779:	8d 81 dc 00 00 00    	lea    eax,[ecx+0xdc]
1001177f:	50                   	push   eax
10011780:	51                   	push   ecx
10011781:	e8 aa 88 10 00       	call   0x1011a030
10011786:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
10011789:	83 c0 08             	add    eax,0x8
1001178c:	50                   	push   eax
1001178d:	57                   	push   edi
1001178e:	e8 4d 88 10 00       	call   0x10119fe0
10011793:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
10011796:	83 c4 1c             	add    esp,0x1c
10011799:	8b 81 48 02 00 00    	mov    eax,DWORD PTR [ecx+0x248]
1001179f:	83 e8 00             	sub    eax,0x0
100117a2:	74 2e                	je     0x100117d2
100117a4:	83 e8 01             	sub    eax,0x1
100117a7:	74 17                	je     0x100117c0
100117a9:	83 e8 01             	sub    eax,0x1
100117ac:	75 3e                	jne    0x100117ec
100117ae:	66 0f 6e 81 50 02 00 	movd   xmm0,DWORD PTR [ecx+0x250]
100117b5:	00 
100117b6:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100117b9:	f3 0f 58 41 10       	addss  xmm0,DWORD PTR [ecx+0x10]
100117be:	eb 22                	jmp    0x100117e2
100117c0:	66 0f 6e 81 50 02 00 	movd   xmm0,DWORD PTR [ecx+0x250]
100117c7:	00 
100117c8:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100117cb:	f3 0f 58 41 0c       	addss  xmm0,DWORD PTR [ecx+0xc]
100117d0:	eb 10                	jmp    0x100117e2
100117d2:	66 0f 6e 81 50 02 00 	movd   xmm0,DWORD PTR [ecx+0x250]
100117d9:	00 
100117da:	0f 5b c0             	cvtdq2ps xmm0,xmm0
100117dd:	f3 0f 58 41 08       	addss  xmm0,DWORD PTR [ecx+0x8]
100117e2:	f3 0f 2c c0          	cvttss2si eax,xmm0
100117e6:	89 81 4c 02 00 00    	mov    DWORD PTR [ecx+0x24c],eax
100117ec:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
100117ef:	5f                   	pop    edi
100117f0:	5e                   	pop    esi
100117f1:	f3 0f 7e 41 08       	movq   xmm0,QWORD PTR [ecx+0x8]
100117f6:	66 0f d6 81 68 02 00 	movq   QWORD PTR [ecx+0x268],xmm0
100117fd:	00 
100117fe:	8b 41 10             	mov    eax,DWORD PTR [ecx+0x10]
10011801:	89 81 70 02 00 00    	mov    DWORD PTR [ecx+0x270],eax
10011807:	c3                   	ret
