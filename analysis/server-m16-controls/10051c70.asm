
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10051c70 <.text+0x50c70>:
10051c70:	56                   	push   esi
10051c71:	68 a4 24 1b 10       	push   0x101b24a4
10051c76:	8b f1                	mov    esi,ecx
10051c78:	e8 13 4d 0c 00       	call   0x10116990
10051c7d:	68 5c 24 1b 10       	push   0x101b245c
10051c82:	e8 09 4d 0c 00       	call   0x10116990
10051c87:	68 f4 9a 1a 10       	push   0x101a9af4
10051c8c:	e8 ff 4c 0c 00       	call   0x10116990
10051c91:	8b 86 6c 01 00 00    	mov    eax,DWORD PTR [esi+0x16c]
10051c97:	83 c4 0c             	add    esp,0xc
10051c9a:	85 c0                	test   eax,eax
10051c9c:	74 09                	je     0x10051ca7
10051c9e:	50                   	push   eax
10051c9f:	e8 9c 4c 0c 00       	call   0x10116940
10051ca4:	83 c4 04             	add    esp,0x4
10051ca7:	8b 86 70 01 00 00    	mov    eax,DWORD PTR [esi+0x170]
10051cad:	85 c0                	test   eax,eax
10051caf:	74 09                	je     0x10051cba
10051cb1:	50                   	push   eax
10051cb2:	e8 89 4c 0c 00       	call   0x10116940
10051cb7:	83 c4 04             	add    esp,0x4
10051cba:	68 c4 24 1b 10       	push   0x101b24c4
10051cbf:	e8 cc 4c 0c 00       	call   0x10116990
10051cc4:	68 10 ec 1a 10       	push   0x101aec10
10051cc9:	89 86 fc 01 00 00    	mov    DWORD PTR [esi+0x1fc],eax
10051ccf:	e8 bc 4c 0c 00       	call   0x10116990
10051cd4:	68 3c b5 1a 10       	push   0x101ab53c
10051cd9:	e8 52 4d 0c 00       	call   0x10116a30
10051cde:	68 d8 24 1b 10       	push   0x101b24d8
10051ce3:	e8 48 4d 0c 00       	call   0x10116a30
10051ce8:	68 f4 24 1b 10       	push   0x101b24f4
10051ced:	e8 3e 4d 0c 00       	call   0x10116a30
10051cf2:	68 10 25 1b 10       	push   0x101b2510
10051cf7:	e8 34 4d 0c 00       	call   0x10116a30
10051cfc:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10051d02:	83 c4 18             	add    esp,0x18
10051d05:	5e                   	pop    esi
10051d06:	85 c9                	test   ecx,ecx
10051d08:	74 16                	je     0x10051d20
10051d0a:	8b 01                	mov    eax,DWORD PTR [ecx]
10051d0c:	ff 50 20             	call   DWORD PTR [eax+0x20]
10051d0f:	85 c0                	test   eax,eax
10051d11:	74 0d                	je     0x10051d20
10051d13:	68 2c 25 1b 10       	push   0x101b252c
10051d18:	e8 73 4c 0c 00       	call   0x10116990
10051d1d:	83 c4 04             	add    esp,0x4
10051d20:	68 50 25 1b 10       	push   0x101b2550
10051d25:	e8 06 4d 0c 00       	call   0x10116a30
10051d2a:	59                   	pop    ecx
10051d2b:	c3                   	ret
