
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\client.dll:     file format pei-i386


Disassembly of section .text:

1003e0b0 <.text+0x3d0b0>:
1003e0b0:	55                   	push   ebp
1003e0b1:	8b ec                	mov    ebp,esp
1003e0b3:	81 ec 84 00 00 00    	sub    esp,0x84
1003e0b9:	a1 00 06 19 10       	mov    eax,ds:0x10190600
1003e0be:	33 c5                	xor    eax,ebp
1003e0c0:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1003e0c3:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
1003e0c6:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
1003e0c9:	50                   	push   eax
1003e0ca:	e8 81 27 04 00       	call   0x10080850
1003e0cf:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003e0d4:	83 c4 08             	add    esp,0x8
1003e0d7:	83 b8 30 14 00 00 00 	cmp    DWORD PTR [eax+0x1430],0x0
1003e0de:	0f 84 da 00 00 00    	je     0x1003e1be
1003e0e4:	e8 77 29 04 00       	call   0x10080a60
1003e0e9:	50                   	push   eax
1003e0ea:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003e0f0:	68 04 6b 14 10       	push   0x10146b04
1003e0f5:	50                   	push   eax
1003e0f6:	e8 05 e8 fc ff       	call   0x1000c900
1003e0fb:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
1003e101:	83 c4 0c             	add    esp,0xc
1003e104:	8d 51 01             	lea    edx,[ecx+0x1]
1003e107:	8a 01                	mov    al,BYTE PTR [ecx]
1003e109:	41                   	inc    ecx
1003e10a:	84 c0                	test   al,al
1003e10c:	75 f9                	jne    0x1003e107
1003e10e:	2b ca                	sub    ecx,edx
1003e110:	83 f9 01             	cmp    ecx,0x1
1003e113:	76 68                	jbe    0x1003e17d
1003e115:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003e11b:	50                   	push   eax
1003e11c:	e8 1f a5 fc ff       	call   0x10008640
1003e121:	83 c4 04             	add    esp,0x4
1003e124:	85 c0                	test   eax,eax
1003e126:	74 3e                	je     0x1003e166
1003e128:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003e12d:	56                   	push   esi
1003e12e:	8b 80 30 14 00 00    	mov    eax,DWORD PTR [eax+0x1430]
1003e134:	8b 80 c4 00 00 00    	mov    eax,DWORD PTR [eax+0xc4]
1003e13a:	8b 30                	mov    esi,DWORD PTR [eax]
1003e13c:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003e142:	50                   	push   eax
1003e143:	e8 f8 a4 fc ff       	call   0x10008640
1003e148:	83 c4 04             	add    esp,0x4
1003e14b:	50                   	push   eax
1003e14c:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003e151:	8b 88 30 14 00 00    	mov    ecx,DWORD PTR [eax+0x1430]
1003e157:	8b 89 c4 00 00 00    	mov    ecx,DWORD PTR [ecx+0xc4]
1003e15d:	ff 96 fc 01 00 00    	call   DWORD PTR [esi+0x1fc]
1003e163:	5e                   	pop    esi
1003e164:	eb 25                	jmp    0x1003e18b
1003e166:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
1003e16c:	50                   	push   eax
1003e16d:	68 08 6b 14 10       	push   0x10146b08
1003e172:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1003e178:	83 c4 08             	add    esp,0x8
1003e17b:	eb 0e                	jmp    0x1003e18b
1003e17d:	68 1c 6b 14 10       	push   0x10146b1c
1003e182:	ff 15 a8 26 1b 10    	call   DWORD PTR ds:0x101b26a8
1003e188:	83 c4 04             	add    esp,0x4
1003e18b:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003e190:	8b 88 30 14 00 00    	mov    ecx,DWORD PTR [eax+0x1430]
1003e196:	8b 01                	mov    eax,DWORD PTR [ecx]
1003e198:	8b 40 28             	mov    eax,DWORD PTR [eax+0x28]
1003e19b:	ff d0                	call   eax
1003e19d:	84 c0                	test   al,al
1003e19f:	75 1d                	jne    0x1003e1be
1003e1a1:	a1 00 26 1b 10       	mov    eax,ds:0x101b2600
1003e1a6:	6a 01                	push   0x1
1003e1a8:	8b 88 30 14 00 00    	mov    ecx,DWORD PTR [eax+0x1430]
1003e1ae:	8b 01                	mov    eax,DWORD PTR [ecx]
1003e1b0:	ff 50 24             	call   DWORD PTR [eax+0x24]
1003e1b3:	8b 0d 00 26 1b 10    	mov    ecx,DWORD PTR ds:0x101b2600
1003e1b9:	e8 12 c9 06 00       	call   0x100aaad0
1003e1be:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
1003e1c1:	b8 01 00 00 00       	mov    eax,0x1
1003e1c6:	33 cd                	xor    ecx,ebp
1003e1c8:	e8 f3 60 07 00       	call   0x100b42c0
1003e1cd:	8b e5                	mov    esp,ebp
1003e1cf:	5d                   	pop    ebp
1003e1d0:	c3                   	ret
