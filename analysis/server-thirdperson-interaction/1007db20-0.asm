
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1007db20 <.text+0x7cb20>:
1007db20:	55                   	push   ebp
1007db21:	8b ec                	mov    ebp,esp
1007db23:	83 ec 18             	sub    esp,0x18
1007db26:	56                   	push   esi
1007db27:	8b f1                	mov    esi,ecx
1007db29:	e8 02 29 04 00       	call   0x100c0430
1007db2e:	80 be 68 03 00 00 00 	cmp    BYTE PTR [esi+0x368],0x0
1007db35:	0f 84 84 00 00 00    	je     0x1007dbbf
1007db3b:	8d 45 e8             	lea    eax,[ebp-0x18]
1007db3e:	8b ce                	mov    ecx,esi
1007db40:	50                   	push   eax
1007db41:	8d 45 f4             	lea    eax,[ebp-0xc]
1007db44:	50                   	push   eax
1007db45:	6a 01                	push   0x1
1007db47:	e8 74 0c f9 ff       	call   0x1000e7c0
1007db4c:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1007db4f:	83 ec 0c             	sub    esp,0xc
1007db52:	8b cc                	mov    ecx,esp
1007db54:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
1007db57:	89 01                	mov    DWORD PTR [ecx],eax
1007db59:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
1007db5c:	6a 50                	push   0x50
1007db5e:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1007db61:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
1007db64:	68 f7 00 00 00       	push   0xf7
1007db69:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1007db6c:	8d 45 f4             	lea    eax,[ebp-0xc]
1007db6f:	68 34 2f 22 10       	push   0x10222f34
1007db74:	50                   	push   eax
1007db75:	e8 f6 9b 09 00       	call   0x10117770
1007db7a:	83 c4 1c             	add    esp,0x1c
1007db7d:	8d 45 e8             	lea    eax,[ebp-0x18]
1007db80:	8b ce                	mov    ecx,esi
1007db82:	50                   	push   eax
1007db83:	8d 45 f4             	lea    eax,[ebp-0xc]
1007db86:	50                   	push   eax
1007db87:	6a 02                	push   0x2
1007db89:	e8 32 0c f9 ff       	call   0x1000e7c0
1007db8e:	8b 56 04             	mov    edx,DWORD PTR [esi+0x4]
1007db91:	83 ec 0c             	sub    esp,0xc
1007db94:	8b cc                	mov    ecx,esp
1007db96:	8b 42 20             	mov    eax,DWORD PTR [edx+0x20]
1007db99:	89 01                	mov    DWORD PTR [ecx],eax
1007db9b:	8b 42 24             	mov    eax,DWORD PTR [edx+0x24]
1007db9e:	6a 50                	push   0x50
1007dba0:	89 41 04             	mov    DWORD PTR [ecx+0x4],eax
1007dba3:	8b 42 28             	mov    eax,DWORD PTR [edx+0x28]
1007dba6:	68 f7 00 00 00       	push   0xf7
1007dbab:	89 41 08             	mov    DWORD PTR [ecx+0x8],eax
1007dbae:	8d 45 f4             	lea    eax,[ebp-0xc]
1007dbb1:	68 34 2f 22 10       	push   0x10222f34
1007dbb6:	50                   	push   eax
1007dbb7:	e8 b4 9b 09 00       	call   0x10117770
1007dbbc:	83 c4 1c             	add    esp,0x1c
1007dbbf:	8b 06                	mov    eax,DWORD PTR [esi]
1007dbc1:	51                   	push   ecx
1007dbc2:	8b ce                	mov    ecx,esi
1007dbc4:	c7 04 24 cd cc cc 3d 	mov    DWORD PTR [esp],0x3dcccccd
1007dbcb:	ff 50 08             	call   DWORD PTR [eax+0x8]
1007dbce:	5e                   	pop    esi
1007dbcf:	8b e5                	mov    esp,ebp
1007dbd1:	5d                   	pop    ebp
1007dbd2:	c3                   	ret
