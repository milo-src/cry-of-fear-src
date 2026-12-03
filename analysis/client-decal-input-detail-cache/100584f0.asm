
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

100584f0 <.text+0x574f0>:
100584f0:	55                   	push   ebp
100584f1:	8b ec                	mov    ebp,esp
100584f3:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
100584f8:	83 ec 44             	sub    esp,0x44
100584fb:	8b 40 38             	mov    eax,DWORD PTR [eax+0x38]
100584fe:	6a 02                	push   0x2
10058500:	ff d0                	call   eax
10058502:	8d 45 bc             	lea    eax,[ebp-0x44]
10058505:	50                   	push   eax
10058506:	6a ff                	push   0xffffffff
10058508:	6a 00                	push   0x0
1005850a:	8d 45 14             	lea    eax,[ebp+0x14]
1005850d:	50                   	push   eax
1005850e:	8d 45 08             	lea    eax,[ebp+0x8]
10058511:	50                   	push   eax
10058512:	a1 58 27 1b 10       	mov    eax,ds:0x101b2758
10058517:	8b 40 3c             	mov    eax,DWORD PTR [eax+0x3c]
1005851a:	ff d0                	call   eax
1005851c:	ff 75 24             	push   DWORD PTR [ebp+0x24]
1005851f:	8d 45 bc             	lea    eax,[ebp-0x44]
10058522:	ff 75 20             	push   DWORD PTR [ebp+0x20]
10058525:	50                   	push   eax
10058526:	e8 15 f8 ff ff       	call   0x10057d40
1005852b:	83 c4 24             	add    esp,0x24
1005852e:	8b e5                	mov    esp,ebp
10058530:	5d                   	pop    ebp
10058531:	c3                   	ret
