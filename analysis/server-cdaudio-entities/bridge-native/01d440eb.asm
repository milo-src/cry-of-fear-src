
D:\Steam\steamapps\common\Cry of Fear\hw.dll:     file format pei-i386


Disassembly of section .text:

01d440eb <.text+0x430eb>:
 1d440eb:	55                   	push   ebp
 1d440ec:	8b ec                	mov    ebp,esp
 1d440ee:	51                   	push   ecx
 1d440ef:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1d440f2:	50                   	push   eax
 1d440f3:	e8 ca 25 00 00       	call   0x1d466c2
 1d440f8:	83 c4 04             	add    esp,0x4
 1d440fb:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 1d440fe:	8b 0d 10 da d7 02    	mov    ecx,DWORD PTR ds:0x2d7da10
 1d44104:	03 4d fc             	add    ecx,DWORD PTR [ebp-0x4]
 1d44107:	3b 0d 0c da d7 02    	cmp    ecx,DWORD PTR ds:0x2d7da0c
 1d4410d:	7c 0f                	jl     0x1d4411e
 1d4410f:	68 70 0b eb 01       	push   0x1eb0b70
 1d44114:	e8 80 69 00 00       	call   0x1d4aa99
 1d44119:	83 c4 04             	add    esp,0x4
 1d4411c:	eb 1e                	jmp    0x1d4413c
 1d4411e:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 1d44121:	52                   	push   edx
 1d44122:	e8 9b 25 00 00       	call   0x1d466c2
 1d44127:	83 c4 04             	add    esp,0x4
 1d4412a:	50                   	push   eax
 1d4412b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1d4412e:	50                   	push   eax
 1d4412f:	68 00 da d7 02       	push   0x2d7da00
 1d44134:	e8 1e 44 00 00       	call   0x1d48557
 1d44139:	83 c4 0c             	add    esp,0xc
 1d4413c:	8b e5                	mov    esp,ebp
 1d4413e:	5d                   	pop    ebp
 1d4413f:	c3                   	ret
