
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10033810 <.text+0x32810>:
10033810:	8b 81 60 01 00 00    	mov    eax,DWORD PTR [ecx+0x160]
10033816:	83 b8 98 1e 00 00 00 	cmp    DWORD PTR [eax+0x1e98],0x0
1003381d:	74 3d                	je     0x1003385c
1003381f:	c7 80 98 1e 00 00 00 	mov    DWORD PTR [eax+0x1e98],0x0
10033826:	00 00 00 
10033829:	8b 91 60 01 00 00    	mov    edx,DWORD PTR [ecx+0x160]
1003382f:	8b 82 d0 05 00 00    	mov    eax,DWORD PTR [edx+0x5d0]
10033835:	a8 01                	test   al,0x1
10033837:	74 0f                	je     0x10033848
10033839:	83 e0 fe             	and    eax,0xfffffffe
1003383c:	89 82 d0 05 00 00    	mov    DWORD PTR [edx+0x5d0],eax
10033842:	8b 91 60 01 00 00    	mov    edx,DWORD PTR [ecx+0x160]
10033848:	8b 82 d0 05 00 00    	mov    eax,DWORD PTR [edx+0x5d0]
1003384e:	a8 02                	test   al,0x2
10033850:	74 53                	je     0x100338a5
10033852:	83 e0 fd             	and    eax,0xfffffffd
10033855:	89 82 d0 05 00 00    	mov    DWORD PTR [edx+0x5d0],eax
1003385b:	c3                   	ret
1003385c:	83 b8 14 1f 00 00 00 	cmp    DWORD PTR [eax+0x1f14],0x0
10033863:	75 36                	jne    0x1003389b
10033865:	8b 90 d0 05 00 00    	mov    edx,DWORD PTR [eax+0x5d0]
1003386b:	56                   	push   esi
1003386c:	f6 c2 01             	test   dl,0x1
1003386f:	75 0f                	jne    0x10033880
10033871:	83 ca 01             	or     edx,0x1
10033874:	89 90 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],edx
1003387a:	8b 81 60 01 00 00    	mov    eax,DWORD PTR [ecx+0x160]
10033880:	8b 90 d0 05 00 00    	mov    edx,DWORD PTR [eax+0x5d0]
10033886:	5e                   	pop    esi
10033887:	f6 c2 02             	test   dl,0x2
1003388a:	74 0f                	je     0x1003389b
1003388c:	83 e2 fd             	and    edx,0xfffffffd
1003388f:	89 90 d0 05 00 00    	mov    DWORD PTR [eax+0x5d0],edx
10033895:	8b 81 60 01 00 00    	mov    eax,DWORD PTR [ecx+0x160]
1003389b:	c7 80 98 1e 00 00 01 	mov    DWORD PTR [eax+0x1e98],0x1
100338a2:	00 00 00 
100338a5:	c3                   	ret
