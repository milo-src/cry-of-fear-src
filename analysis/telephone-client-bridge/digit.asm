
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10033700 <.text+0x32700>:
10033700:	55                   	push   ebp
10033701:	8b ec                	mov    ebp,esp
10033703:	51                   	push   ecx
10033704:	80 b9 c4 00 00 00 00 	cmp    BYTE PTR [ecx+0xc4],0x0
1003370b:	75 71                	jne    0x1003377e
1003370d:	57                   	push   edi
1003370e:	8d b9 dc 00 00 00    	lea    edi,[ecx+0xdc]
10033714:	8b cf                	mov    ecx,edi
10033716:	8d 51 01             	lea    edx,[ecx+0x1]
10033719:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [eax+0x0]
10033720:	8a 01                	mov    al,BYTE PTR [ecx]
10033722:	41                   	inc    ecx
10033723:	84 c0                	test   al,al
10033725:	75 f9                	jne    0x10033720
10033727:	2b ca                	sub    ecx,edx
10033729:	83 f9 0f             	cmp    ecx,0xf
1003372c:	73 4f                	jae    0x1003377d
1003372e:	56                   	push   esi
1003372f:	6a 0a                	push   0xa
10033731:	8d 45 fc             	lea    eax,[ebp-0x4]
10033734:	50                   	push   eax
10033735:	ff 75 08             	push   DWORD PTR [ebp+0x8]
10033738:	e8 2c 8a 0d 00       	call   0x1010c169
1003373d:	8d 55 fc             	lea    edx,[ebp-0x4]
10033740:	83 c4 0c             	add    esp,0xc
10033743:	8b f2                	mov    esi,edx
10033745:	8a 02                	mov    al,BYTE PTR [edx]
10033747:	42                   	inc    edx
10033748:	84 c0                	test   al,al
1003374a:	75 f9                	jne    0x10033745
1003374c:	2b d6                	sub    edx,esi
1003374e:	4f                   	dec    edi
1003374f:	90                   	nop
10033750:	8a 47 01             	mov    al,BYTE PTR [edi+0x1]
10033753:	47                   	inc    edi
10033754:	84 c0                	test   al,al
10033756:	75 f8                	jne    0x10033750
10033758:	8b ca                	mov    ecx,edx
1003375a:	c1 e9 02             	shr    ecx,0x2
1003375d:	f3 a5                	rep movs DWORD PTR es:[edi],DWORD PTR ds:[esi]
1003375f:	8b ca                	mov    ecx,edx
10033761:	83 e1 03             	and    ecx,0x3
10033764:	f3 a4                	rep movs BYTE PTR es:[edi],BYTE PTR ds:[esi]
10033766:	51                   	push   ecx
10033767:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
1003376e:	68 10 4a 14 10       	push   0x10144a10
10033773:	ff 15 60 26 1b 10    	call   DWORD PTR ds:0x101b2660
10033779:	83 c4 08             	add    esp,0x8
1003377c:	5e                   	pop    esi
1003377d:	5f                   	pop    edi
1003377e:	8b e5                	mov    esp,ebp
10033780:	5d                   	pop    ebp
10033781:	c2 04 00             	ret    0x4
