
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100f020b <.text+0xef20b>:
100f020b:	e8 10 91 02 00       	call   0x10119320
100f0210:	83 c4 04             	add    esp,0x4
100f0213:	8b ce                	mov    ecx,esi
100f0215:	e8 e6 4d ff ff       	call   0x100e5000
100f021a:	8b ce                	mov    ecx,esi
100f021c:	e8 4f 91 00 00       	call   0x100f9370
100f0221:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
100f0227:	85 c9                	test   ecx,ecx
100f0229:	74 14                	je     0x100f023f
100f022b:	8b 01                	mov    eax,DWORD PTR [ecx]
100f022d:	8b 40 14             	mov    eax,DWORD PTR [eax+0x14]
100f0230:	ff d0                	call   eax
100f0232:	85 c0                	test   eax,eax
100f0234:	74 09                	je     0x100f023f
100f0236:	83 a6 00 25 00 00 fd 	and    DWORD PTR [esi+0x2500],0xfffffffd
100f023d:	eb 07                	jmp    0x100f0246
100f023f:	83 8e 00 25 00 00 02 	or     DWORD PTR [esi+0x2500],0x2
100f0246:	8b 06                	mov    eax,DWORD PTR [esi]
100f0248:	8b ce                	mov    ecx,esi
100f024a:	ff 90 58 02 00 00    	call   DWORD PTR [eax+0x258]
100f0250:	8b ce                	mov    ecx,esi
100f0252:	e8 29 cc fe ff       	call   0x100dce80
100f0257:	8b ce                	mov    ecx,esi
100f0259:	e8 02 cc fe ff       	call   0x100dce60
100f025e:	8b ce                	mov    ecx,esi
100f0260:	e8 ab c7 fe ff       	call   0x100dca10
