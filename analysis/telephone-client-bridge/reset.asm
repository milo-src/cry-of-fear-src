
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

10033860 <.text+0x32860>:
10033860:	f3 0f 7e 05 ac 49 14 	movq   xmm0,QWORD PTR ds:0x101449ac
10033867:	10 
10033868:	56                   	push   esi
10033869:	8b f1                	mov    esi,ecx
1003386b:	6a 10                	push   0x10
1003386d:	68 08 b1 13 10       	push   0x1013b108
10033872:	66 0f d6 86 cc 00 00 	movq   QWORD PTR [esi+0xcc],xmm0
10033879:	00 
1003387a:	a0 b4 49 14 10       	mov    al,ds:0x101449b4
1003387f:	88 86 d4 00 00 00    	mov    BYTE PTR [esi+0xd4],al
10033885:	8d 86 dc 00 00 00    	lea    eax,[esi+0xdc]
1003388b:	50                   	push   eax
1003388c:	e8 6f af 0c 00       	call   0x100fe800
10033891:	8b 06                	mov    eax,DWORD PTR [esi]
10033893:	83 c4 0c             	add    esp,0xc
10033896:	8b ce                	mov    ecx,esi
10033898:	6a 00                	push   0x0
1003389a:	ff 50 24             	call   DWORD PTR [eax+0x24]
1003389d:	5e                   	pop    esi
1003389e:	c3                   	ret
