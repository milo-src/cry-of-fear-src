
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007afc0 <.text+0x79fc0>:
1007afc0:	56                   	push   esi
1007afc1:	68 9c bd 1b 10       	push   0x101bbd9c
1007afc6:	8b f1                	mov    esi,ecx
1007afc8:	e8 c3 b9 09 00       	call   0x10116990
1007afcd:	68 48 bd 1b 10       	push   0x101bbd48
1007afd2:	e8 b9 b9 09 00       	call   0x10116990
1007afd7:	68 f4 9a 1a 10       	push   0x101a9af4
1007afdc:	e8 af b9 09 00       	call   0x10116990
1007afe1:	68 c4 bd 1b 10       	push   0x101bbdc4
1007afe6:	e8 45 ba 09 00       	call   0x10116a30
1007afeb:	68 e8 bd 1b 10       	push   0x101bbde8
1007aff0:	e8 3b ba 09 00       	call   0x10116a30
1007aff5:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
1007affb:	83 c4 14             	add    esp,0x14
1007affe:	85 c0                	test   eax,eax
1007b000:	74 09                	je     0x1007b00b
1007b002:	50                   	push   eax
1007b003:	e8 38 b9 09 00       	call   0x10116940
1007b008:	83 c4 04             	add    esp,0x4
1007b00b:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
1007b011:	5e                   	pop    esi
1007b012:	85 c0                	test   eax,eax
1007b014:	74 09                	je     0x1007b01f
1007b016:	50                   	push   eax
1007b017:	e8 24 b9 09 00       	call   0x10116940
1007b01c:	83 c4 04             	add    esp,0x4
1007b01f:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
1007b025:	85 c9                	test   ecx,ecx
1007b027:	74 14                	je     0x1007b03d
1007b029:	8b 01                	mov    eax,DWORD PTR [ecx]
1007b02b:	ff 50 20             	call   DWORD PTR [eax+0x20]
1007b02e:	85 c0                	test   eax,eax
1007b030:	74 0b                	je     0x1007b03d
1007b032:	68 0c be 1b 10       	push   0x101bbe0c
1007b037:	e8 54 b9 09 00       	call   0x10116990
1007b03c:	59                   	pop    ecx
1007b03d:	c3                   	ret
