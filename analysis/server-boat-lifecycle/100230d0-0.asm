
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100230d0 <.text+0x220d0>:
100230d0:	56                   	push   esi
100230d1:	57                   	push   edi
100230d2:	8b f9                	mov    edi,ecx
100230d4:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100230d7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100230dd:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
100230e3:	8b f0                	mov    esi,eax
100230e5:	83 c4 04             	add    esp,0x4
100230e8:	85 f6                	test   esi,esi
100230ea:	75 13                	jne    0x100230ff
100230ec:	68 5c 61 1a 10       	push   0x101a615c
100230f1:	6a 01                	push   0x1
100230f3:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100230f9:	83 c4 08             	add    esp,0x8
100230fc:	5f                   	pop    edi
100230fd:	5e                   	pop    esi
100230fe:	c3                   	ret
100230ff:	8b 57 04             	mov    edx,DWORD PTR [edi+0x4]
10023102:	8d 46 6c             	lea    eax,[esi+0x6c]
10023105:	69 8a 2c 01 00 00 b0 	imul   ecx,DWORD PTR [edx+0x12c],0xb0
1002310c:	00 00 00 
1002310f:	03 8e a8 00 00 00    	add    ecx,DWORD PTR [esi+0xa8]
10023115:	03 c1                	add    eax,ecx
10023117:	50                   	push   eax
10023118:	8d 46 60             	lea    eax,[esi+0x60]
1002311b:	03 c1                	add    eax,ecx
1002311d:	50                   	push   eax
1002311e:	52                   	push   edx
1002311f:	e8 0c 6f 0f 00       	call   0x1011a030
10023124:	83 c4 0c             	add    esp,0xc
10023127:	5f                   	pop    edi
10023128:	5e                   	pop    esi
10023129:	c3                   	ret
