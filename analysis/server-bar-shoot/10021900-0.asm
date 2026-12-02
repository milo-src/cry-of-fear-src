
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10021900 <.text+0x20900>:
10021900:	55                   	push   ebp
10021901:	8b ec                	mov    ebp,esp
10021903:	56                   	push   esi
10021904:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10021907:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1002190a:	85 f6                	test   esi,esi
1002190c:	75 13                	jne    0x10021921
1002190e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10021914:	85 c0                	test   eax,eax
10021916:	74 06                	je     0x1002191e
10021918:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1002191e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10021921:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10021927:	85 c9                	test   ecx,ecx
10021929:	74 07                	je     0x10021932
1002192b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1002192e:	85 c0                	test   eax,eax
10021930:	75 27                	jne    0x10021959
10021932:	68 ec 00 00 00       	push   0xec
10021937:	51                   	push   ecx
10021938:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1002193e:	83 c4 08             	add    esp,0x8
10021941:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
10021944:	85 c0                	test   eax,eax
10021946:	74 0c                	je     0x10021954
10021948:	c7 00 98 a4 1a 10    	mov    DWORD PTR [eax],0x101aa498
1002194e:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021951:	5e                   	pop    esi
10021952:	5d                   	pop    ebp
10021953:	c3                   	ret
10021954:	33 c0                	xor    eax,eax
10021956:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
10021959:	5e                   	pop    esi
1002195a:	5d                   	pop    ebp
1002195b:	c3                   	ret
