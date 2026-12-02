
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10090780 <.text+0x8f780>:
10090780:	55                   	push   ebp
10090781:	8b ec                	mov    ebp,esp
10090783:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10090786:	ff 75 10             	push   DWORD PTR [ebp+0x10]
10090789:	e8 c2 00 ff ff       	call   0x10080850
1009078e:	83 c4 08             	add    esp,0x8
10090791:	e8 ca 02 ff ff       	call   0x10080a60
10090796:	ba 70 58 54 10       	mov    edx,0x10545870
1009079b:	2b d0                	sub    edx,eax
1009079d:	0f 1f 00             	nop    DWORD PTR [eax]
100907a0:	8a 08                	mov    cl,BYTE PTR [eax]
100907a2:	8d 40 01             	lea    eax,[eax+0x1]
100907a5:	88 4c 02 ff          	mov    BYTE PTR [edx+eax*1-0x1],cl
100907a9:	84 c9                	test   cl,cl
100907ab:	75 f3                	jne    0x100907a0
100907ad:	e8 fe 00 ff ff       	call   0x100808b0
100907b2:	a3 b4 58 54 10       	mov    ds:0x105458b4,eax
100907b7:	e8 f4 00 ff ff       	call   0x100808b0
100907bc:	a3 64 58 54 10       	mov    ds:0x10545864,eax
100907c1:	e8 ea 00 ff ff       	call   0x100808b0
100907c6:	a3 68 58 54 10       	mov    ds:0x10545868,eax
100907cb:	e8 40 02 ff ff       	call   0x10080a10
100907d0:	a3 a8 57 54 10       	mov    ds:0x105457a8,eax
100907d5:	e8 a6 df 01 00       	call   0x100ae780
100907da:	8b 0d 18 95 55 10    	mov    ecx,DWORD PTR ds:0x10559518
100907e0:	85 c0                	test   eax,eax
100907e2:	0f 45 c8             	cmovne ecx,eax
100907e5:	b8 70 58 54 10       	mov    eax,0x10545870
100907ea:	89 0d 18 95 55 10    	mov    DWORD PTR ds:0x10559518,ecx
100907f0:	b9 c0 95 14 10       	mov    ecx,0x101495c0
100907f5:	8a 10                	mov    dl,BYTE PTR [eax]
100907f7:	3a 11                	cmp    dl,BYTE PTR [ecx]
100907f9:	75 1a                	jne    0x10090815
100907fb:	84 d2                	test   dl,dl
100907fd:	74 12                	je     0x10090811
100907ff:	8a 50 01             	mov    dl,BYTE PTR [eax+0x1]
10090802:	3a 51 01             	cmp    dl,BYTE PTR [ecx+0x1]
10090805:	75 0e                	jne    0x10090815
10090807:	83 c0 02             	add    eax,0x2
1009080a:	83 c1 02             	add    ecx,0x2
1009080d:	84 d2                	test   dl,dl
1009080f:	75 e4                	jne    0x100907f5
10090811:	33 c9                	xor    ecx,ecx
10090813:	eb 05                	jmp    0x1009081a
10090815:	1b c9                	sbb    ecx,ecx
10090817:	83 c9 01             	or     ecx,0x1
1009081a:	8b c1                	mov    eax,ecx
1009081c:	f7 d8                	neg    eax
1009081e:	6a 01                	push   0x1
10090820:	1b c0                	sbb    eax,eax
10090822:	83 e0 03             	and    eax,0x3
10090825:	a3 b0 58 54 10       	mov    ds:0x105458b0,eax
1009082a:	33 c0                	xor    eax,eax
1009082c:	85 c9                	test   ecx,ecx
1009082e:	68 70 58 54 10       	push   0x10545870
10090833:	0f 94 c0             	sete   al
10090836:	a3 6c 58 54 10       	mov    ds:0x1054586c,eax
1009083b:	ff 15 bc 57 54 10    	call   DWORD PTR ds:0x105457bc
10090841:	50                   	push   eax
10090842:	ff 15 c0 57 54 10    	call   DWORD PTR ds:0x105457c0
10090848:	83 c4 0c             	add    esp,0xc
1009084b:	b8 01 00 00 00       	mov    eax,0x1
10090850:	5d                   	pop    ebp
10090851:	c3                   	ret
