
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10065e70 <.text+0x64e70>:
10065e70:	55                   	push   ebp
10065e71:	8b ec                	mov    ebp,esp
10065e73:	56                   	push   esi
10065e74:	8b f1                	mov    esi,ecx
10065e76:	8b 0d e4 2e 22 10    	mov    ecx,DWORD PTR ds:0x10222ee4
10065e7c:	85 c9                	test   ecx,ecx
10065e7e:	74 5c                	je     0x10065edc
10065e80:	8b 01                	mov    eax,DWORD PTR [ecx]
10065e82:	ff 50 20             	call   DWORD PTR [eax+0x20]
10065e85:	85 c0                	test   eax,eax
10065e87:	74 53                	je     0x10065edc
10065e89:	6a 00                	push   0x0
10065e8b:	6a 0f                	push   0xf
10065e8d:	8b 4d 08             	mov    ecx,DWORD PTR [ebp+0x8]
10065e90:	68 fc 77 1b 10       	push   0x101b77fc
10065e95:	6a 05                	push   0x5
10065e97:	8b 01                	mov    eax,DWORD PTR [ecx]
10065e99:	ff 90 94 00 00 00    	call   DWORD PTR [eax+0x94]
10065e9f:	83 f8 ff             	cmp    eax,0xffffffff
10065ea2:	74 3e                	je     0x10065ee2
10065ea4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10065ea7:	6a 64                	push   0x64
10065ea9:	6a 00                	push   0x0
10065eab:	83 ec 08             	sub    esp,0x8
10065eae:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
10065eb5:	3f 
10065eb6:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10065ebd:	68 3c b5 1a 10       	push   0x101ab53c
10065ec2:	6a 03                	push   0x3
10065ec4:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10065eca:	e8 21 6b 09 00       	call   0x100fc9f0
10065ecf:	83 c4 1c             	add    esp,0x1c
10065ed2:	b8 01 00 00 00       	mov    eax,0x1
10065ed7:	5e                   	pop    esi
10065ed8:	5d                   	pop    ebp
10065ed9:	c2 04 00             	ret    0x4
10065edc:	6a 00                	push   0x0
10065ede:	6a 32                	push   0x32
10065ee0:	eb ab                	jmp    0x10065e8d
10065ee2:	33 c0                	xor    eax,eax
10065ee4:	5e                   	pop    esi
10065ee5:	5d                   	pop    ebp
10065ee6:	c2 04 00             	ret    0x4
