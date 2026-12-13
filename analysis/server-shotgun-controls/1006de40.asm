
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1006de40 <.text+0x6ce40>:
1006de40:	56                   	push   esi
1006de41:	68 d8 90 1b 10       	push   0x101b90d8
1006de46:	8b f1                	mov    esi,ecx
1006de48:	e8 43 8b 0a 00       	call   0x10116990
1006de4d:	68 84 90 1b 10       	push   0x101b9084
1006de52:	e8 39 8b 0a 00       	call   0x10116990
1006de57:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
1006de5d:	83 c4 08             	add    esp,0x8
1006de60:	85 c0                	test   eax,eax
1006de62:	74 09                	je     0x1006de6d
1006de64:	50                   	push   eax
1006de65:	e8 d6 8a 0a 00       	call   0x10116940
1006de6a:	83 c4 04             	add    esp,0x4
1006de6d:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1006de73:	85 c0                	test   eax,eax
1006de75:	74 09                	je     0x1006de80
1006de77:	50                   	push   eax
1006de78:	e8 c3 8a 0a 00       	call   0x10116940
1006de7d:	83 c4 04             	add    esp,0x4
1006de80:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1006de86:	85 c9                	test   ecx,ecx
1006de88:	74 16                	je     0x1006dea0
1006de8a:	8b 01                	mov    eax,DWORD PTR [ecx]
1006de8c:	ff 50 20             	call   DWORD PTR [eax+0x20]
1006de8f:	85 c0                	test   eax,eax
1006de91:	74 0d                	je     0x1006dea0
1006de93:	68 00 91 1b 10       	push   0x101b9100
1006de98:	e8 f3 8a 0a 00       	call   0x10116990
1006de9d:	83 c4 04             	add    esp,0x4
1006dea0:	68 f4 9a 1a 10       	push   0x101a9af4
1006dea5:	e8 e6 8a 0a 00       	call   0x10116990
1006deaa:	68 2c 91 1b 10       	push   0x101b912c
1006deaf:	e8 dc 8a 0a 00       	call   0x10116990
1006deb4:	68 3c b5 1a 10       	push   0x101ab53c
1006deb9:	89 86 00 02 00 00    	mov    DWORD PTR [esi+0x200],eax
1006debf:	e8 6c 8b 0a 00       	call   0x10116a30
1006dec4:	68 44 91 1b 10       	push   0x101b9144
1006dec9:	e8 62 8b 0a 00       	call   0x10116a30
1006dece:	68 60 91 1b 10       	push   0x101b9160
1006ded3:	e8 58 8b 0a 00       	call   0x10116a30
1006ded8:	68 7c 91 1b 10       	push   0x101b917c
1006dedd:	e8 4e 8b 0a 00       	call   0x10116a30
1006dee2:	68 a0 91 1b 10       	push   0x101b91a0
1006dee7:	e8 44 8b 0a 00       	call   0x10116a30
1006deec:	68 c0 91 1b 10       	push   0x101b91c0
1006def1:	e8 3a 8b 0a 00       	call   0x10116a30
1006def6:	83 c4 20             	add    esp,0x20
1006def9:	5e                   	pop    esi
1006defa:	c3                   	ret
