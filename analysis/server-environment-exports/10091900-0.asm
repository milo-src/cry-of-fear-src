
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091900 <.text+0x90900>:
10091900:	55                   	push   ebp
10091901:	8b ec                	mov    ebp,esp
10091903:	56                   	push   esi
10091904:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091907:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009190a:	85 f6                	test   esi,esi
1009190c:	75 13                	jne    0x10091921
1009190e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091914:	85 c0                	test   eax,eax
10091916:	74 06                	je     0x1009191e
10091918:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009191e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091921:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091927:	85 c9                	test   ecx,ecx
10091929:	74 07                	je     0x10091932
1009192b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009192e:	85 c0                	test   eax,eax
10091930:	75 27                	jne    0x10091959
10091932:	68 f0 00 00 00       	push   0xf0
10091937:	51                   	push   ecx
10091938:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009193e:	83 c4 08             	add    esp,0x8
10091941:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10091944:	85 c0                	test   eax,eax
10091946:	74 0c                	je     0x10091954
10091948:	c7 00 3c 1c 1c 10    	mov    DWORD PTR [eax],0x101c1c3c
1009194e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091951:	5e                   	pop    esi
10091952:	5d                   	pop    ebp
10091953:	c3                   	ret
10091954:	33 c0                	xor    eax,eax
10091956:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10091959:	5e                   	pop    esi
1009195a:	5d                   	pop    ebp
1009195b:	c3                   	ret
