
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10091960 <.text+0x90960>:
10091960:	55                   	push   ebp
10091961:	8b ec                	mov    ebp,esp
10091963:	56                   	push   esi
10091964:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10091967:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
1009196a:	85 f6                	test   esi,esi
1009196c:	75 13                	jne    0x10091981
1009196e:	ff 15 9c 2f 22 10    	call   DWORD PTR ds:0x10222f9c
10091974:	85 c0                	test   eax,eax
10091976:	74 06                	je     0x1009197e
10091978:	8d b0 80 00 00 00    	lea    esi,[eax+0x80]
1009197e:	89 75 08             	mov    DWORD PTR [ebp+0x8],esi
10091981:	8b 8e 0c 02 00 00    	mov    ecx,DWORD PTR [esi+0x20c]
10091987:	85 c9                	test   ecx,ecx
10091989:	74 07                	je     0x10091992
1009198b:	8b 41 7c             	mov    eax,DWORD PTR [ecx+0x7c]
1009198e:	85 c0                	test   eax,eax
10091990:	75 27                	jne    0x100919b9
10091992:	68 20 01 00 00       	push   0x120
10091997:	51                   	push   ecx
10091998:	ff 15 44 30 22 10    	call   DWORD PTR ds:0x10223044
1009199e:	83 c4 08             	add    esp,0x8
100919a1:	89 45 08             	mov    DWORD PTR [ebp+0x8],eax
100919a4:	85 c0                	test   eax,eax
100919a6:	74 0c                	je     0x100919b4
100919a8:	c7 00 a0 00 1c 10    	mov    DWORD PTR [eax],0x101c00a0
100919ae:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100919b1:	5e                   	pop    esi
100919b2:	5d                   	pop    ebp
100919b3:	c3                   	ret
100919b4:	33 c0                	xor    eax,eax
100919b6:	89 70 04             	mov    DWORD PTR [eax+0x4],esi
100919b9:	5e                   	pop    esi
100919ba:	5d                   	pop    ebp
100919bb:	c3                   	ret
