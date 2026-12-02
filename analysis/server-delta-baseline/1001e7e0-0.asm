
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1001e7e0 <.text+0x1d7e0>:
1001e7e0:	55                   	push   ebp
1001e7e1:	8b ec                	mov    ebp,esp
1001e7e3:	83 3d 08 2e 22 10 00 	cmp    DWORD PTR ds:0x10222e08,0x0
1001e7ea:	56                   	push   esi
1001e7eb:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
1001e7ee:	57                   	push   edi
1001e7ef:	75 13                	jne    0x1001e804
1001e7f1:	56                   	push   esi
1001e7f2:	e8 c9 00 00 00       	call   0x1001e8c0
1001e7f7:	83 c4 04             	add    esp,0x4
1001e7fa:	c7 05 08 2e 22 10 01 	mov    DWORD PTR ds:0x10222e08,0x1
1001e801:	00 00 00 
1001e804:	ff 15 50 31 22 10    	call   DWORD PTR ds:0x10223150
1001e80a:	8b 7d 10             	mov    edi,DWORD PTR [ebp+0x10]
1001e80d:	8b 4f 04             	mov    ecx,DWORD PTR [edi+0x4]
1001e810:	49                   	dec    ecx
1001e811:	3b c8                	cmp    ecx,eax
1001e813:	75 2a                	jne    0x1001e83f
1001e815:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001e81b:	56                   	push   esi
1001e81c:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001e822:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001e828:	56                   	push   esi
1001e829:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001e82f:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001e835:	56                   	push   esi
1001e836:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001e83c:	83 c4 18             	add    esp,0x18
1001e83f:	83 7f 58 0c          	cmp    DWORD PTR [edi+0x58],0xc
1001e843:	75 37                	jne    0x1001e87c
1001e845:	83 bf 94 00 00 00 00 	cmp    DWORD PTR [edi+0x94],0x0
1001e84c:	74 2e                	je     0x1001e87c
1001e84e:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001e854:	56                   	push   esi
1001e855:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001e85b:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001e861:	56                   	push   esi
1001e862:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001e868:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001e86e:	56                   	push   esi
1001e86f:	ff 15 60 31 22 10    	call   DWORD PTR ds:0x10223160
1001e875:	83 c4 18             	add    esp,0x18
1001e878:	5f                   	pop    edi
1001e879:	5e                   	pop    esi
1001e87a:	5d                   	pop    ebp
1001e87b:	c3                   	ret
1001e87c:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
1001e87f:	8b 8f 94 00 00 00    	mov    ecx,DWORD PTR [edi+0x94]
1001e885:	3b 88 94 00 00 00    	cmp    ecx,DWORD PTR [eax+0x94]
1001e88b:	74 2a                	je     0x1001e8b7
1001e88d:	ff 35 28 1e 21 10    	push   DWORD PTR ds:0x10211e28
1001e893:	56                   	push   esi
1001e894:	ff 15 5c 31 22 10    	call   DWORD PTR ds:0x1022315c
1001e89a:	ff 35 4c 1e 21 10    	push   DWORD PTR ds:0x10211e4c
1001e8a0:	56                   	push   esi
1001e8a1:	ff 15 5c 31 22 10    	call   DWORD PTR ds:0x1022315c
1001e8a7:	ff 35 70 1e 21 10    	push   DWORD PTR ds:0x10211e70
1001e8ad:	56                   	push   esi
1001e8ae:	ff 15 5c 31 22 10    	call   DWORD PTR ds:0x1022315c
1001e8b4:	83 c4 18             	add    esp,0x18
1001e8b7:	5f                   	pop    edi
1001e8b8:	5e                   	pop    esi
1001e8b9:	5d                   	pop    ebp
1001e8ba:	c3                   	ret
