
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10083120 <.text+0x82120>:
10083120:	55                   	push   ebp
10083121:	8b ec                	mov    ebp,esp
10083123:	81 ec b0 00 00 00    	sub    esp,0xb0
10083129:	a1 f4 ba 21 10       	mov    eax,ds:0x1021baf4
1008312e:	33 c5                	xor    eax,ebp
10083130:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
10083133:	53                   	push   ebx
10083134:	56                   	push   esi
10083135:	8b 75 08             	mov    esi,DWORD PTR [ebp+0x8]
10083138:	8b d9                	mov    ebx,ecx
1008313a:	85 f6                	test   esi,esi
1008313c:	0f 84 bf 02 00 00    	je     0x10083401
10083142:	8b 06                	mov    eax,DWORD PTR [esi]
10083144:	8b ce                	mov    ecx,esi
10083146:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
1008314c:	85 c0                	test   eax,eax
1008314e:	0f 84 ad 02 00 00    	je     0x10083401
10083154:	ff 76 04             	push   DWORD PTR [esi+0x4]
10083157:	e8 84 f4 f8 ff       	call   0x100125e0
1008315c:	68 40 88 1a 10       	push   0x101a8840
10083161:	6a 00                	push   0x0
10083163:	89 85 58 ff ff ff    	mov    DWORD PTR [ebp-0xa8],eax
10083169:	e8 f2 52 09 00       	call   0x10118460
1008316e:	83 c4 0c             	add    esp,0xc
10083171:	89 85 50 ff ff ff    	mov    DWORD PTR [ebp-0xb0],eax
10083177:	85 c0                	test   eax,eax
10083179:	75 22                	jne    0x1008319d
1008317b:	68 00 e1 1b 10       	push   0x101be100
10083180:	6a 01                	push   0x1
10083182:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
10083188:	83 c4 08             	add    esp,0x8
1008318b:	5e                   	pop    esi
1008318c:	5b                   	pop    ebx
1008318d:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10083190:	33 cd                	xor    ecx,ebp
10083192:	e8 1c aa 0b 00       	call   0x1013dbb3
10083197:	8b e5                	mov    esp,ebp
10083199:	5d                   	pop    ebp
1008319a:	c2 10 00             	ret    0x10
1008319d:	8b 48 04             	mov    ecx,DWORD PTR [eax+0x4]
100831a0:	57                   	push   edi
100831a1:	8b 81 4c 02 00 00    	mov    eax,DWORD PTR [ecx+0x24c]
100831a7:	89 85 54 ff ff ff    	mov    DWORD PTR [ebp-0xac],eax
100831ad:	85 c0                	test   eax,eax
100831af:	0f 84 34 02 00 00    	je     0x100833e9
100831b5:	8b b9 50 02 00 00    	mov    edi,DWORD PTR [ecx+0x250]
100831bb:	85 ff                	test   edi,edi
100831bd:	0f 84 26 02 00 00    	je     0x100833e9
100831c3:	83 bb 04 01 00 00 00 	cmp    DWORD PTR [ebx+0x104],0x0
100831ca:	0f 85 85 01 00 00    	jne    0x10083355
100831d0:	80 bb 00 01 00 00 00 	cmp    BYTE PTR [ebx+0x100],0x0
100831d7:	0f 85 78 01 00 00    	jne    0x10083355
100831dd:	8b 4b 04             	mov    ecx,DWORD PTR [ebx+0x4]
100831e0:	c6 83 00 01 00 00 01 	mov    BYTE PTR [ebx+0x100],0x1
100831e7:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
100831ed:	8d 41 50             	lea    eax,[ecx+0x50]
100831f0:	50                   	push   eax
100831f1:	8d 41 08             	lea    eax,[ecx+0x8]
100831f4:	50                   	push   eax
100831f5:	68 38 e1 1b 10       	push   0x101be138
100831fa:	e8 51 47 f9 ff       	call   0x10017950
100831ff:	83 c4 10             	add    esp,0x10
10083202:	85 c0                	test   eax,eax
10083204:	0f 84 4b 01 00 00    	je     0x10083355
1008320a:	ff 70 04             	push   DWORD PTR [eax+0x4]
1008320d:	e8 4e 53 f9 ff       	call   0x10018560
10083212:	8b f0                	mov    esi,eax
10083214:	8b 85 50 ff ff ff    	mov    eax,DWORD PTR [ebp-0xb0]
1008321a:	ff 70 04             	push   DWORD PTR [eax+0x4]
1008321d:	e8 9e 53 f9 ff       	call   0x100185c0
10083222:	83 c4 08             	add    esp,0x8
10083225:	85 f6                	test   esi,esi
10083227:	0f 84 28 01 00 00    	je     0x10083355
1008322d:	85 c0                	test   eax,eax
1008322f:	0f 84 20 01 00 00    	je     0x10083355
10083235:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10083238:	8b 8d 54 ff ff ff    	mov    ecx,DWORD PTR [ebp-0xac]
1008323e:	8b 90 48 02 00 00    	mov    edx,DWORD PTR [eax+0x248]
10083244:	8d 41 ff             	lea    eax,[ecx-0x1]
10083247:	83 f8 07             	cmp    eax,0x7
1008324a:	0f 87 d6 00 00 00    	ja     0x10083326
10083250:	8d 47 ff             	lea    eax,[edi-0x1]
10083253:	85 d2                	test   edx,edx
10083255:	74 60                	je     0x100832b7
10083257:	83 f8 07             	cmp    eax,0x7
1008325a:	0f 87 c6 00 00 00    	ja     0x10083326
10083260:	57                   	push   edi
10083261:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
10083267:	68 48 e1 1b 10       	push   0x101be148
1008326c:	50                   	push   eax
1008326d:	e8 ee be f9 ff       	call   0x1001f160
10083272:	6a 20                	push   0x20
10083274:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
1008327a:	50                   	push   eax
1008327b:	8d 86 dc 00 00 00    	lea    eax,[esi+0xdc]
10083281:	50                   	push   eax
10083282:	e8 79 c4 0e 00       	call   0x1016f700
10083287:	ff 34 bd e8 41 21 10 	push   DWORD PTR [edi*4+0x102141e8]
1008328e:	8d 45 dc             	lea    eax,[ebp-0x24]
10083291:	68 50 e1 1b 10       	push   0x101be150
10083296:	50                   	push   eax
10083297:	e8 c4 be f9 ff       	call   0x1001f160
1008329c:	6a 20                	push   0x20
1008329e:	8d 45 dc             	lea    eax,[ebp-0x24]
100832a1:	50                   	push   eax
100832a2:	8d 86 5c 01 00 00    	lea    eax,[esi+0x15c]
100832a8:	50                   	push   eax
100832a9:	e8 52 c4 0e 00       	call   0x1016f700
100832ae:	6a 30                	push   0x30
100832b0:	68 58 e1 1b 10       	push   0x101be158
100832b5:	eb 60                	jmp    0x10083317
100832b7:	83 f8 07             	cmp    eax,0x7
100832ba:	77 6a                	ja     0x10083326
100832bc:	51                   	push   ecx
100832bd:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
100832c3:	68 78 e1 1b 10       	push   0x101be178
100832c8:	50                   	push   eax
100832c9:	e8 92 be f9 ff       	call   0x1001f160
100832ce:	6a 20                	push   0x20
100832d0:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
100832d6:	50                   	push   eax
100832d7:	8d 86 dc 00 00 00    	lea    eax,[esi+0xdc]
100832dd:	50                   	push   eax
100832de:	e8 1d c4 0e 00       	call   0x1016f700
100832e3:	8b 85 54 ff ff ff    	mov    eax,DWORD PTR [ebp-0xac]
100832e9:	ff 34 85 14 3f 21 10 	push   DWORD PTR [eax*4+0x10213f14]
100832f0:	8d 45 dc             	lea    eax,[ebp-0x24]
100832f3:	68 50 e1 1b 10       	push   0x101be150
100832f8:	50                   	push   eax
100832f9:	e8 62 be f9 ff       	call   0x1001f160
100832fe:	6a 20                	push   0x20
10083300:	8d 45 dc             	lea    eax,[ebp-0x24]
10083303:	50                   	push   eax
10083304:	8d 86 5c 01 00 00    	lea    eax,[esi+0x15c]
1008330a:	50                   	push   eax
1008330b:	e8 f0 c3 0e 00       	call   0x1016f700
10083310:	6a 30                	push   0x30
10083312:	68 80 e1 1b 10       	push   0x101be180
10083317:	8d 86 e0 01 00 00    	lea    eax,[esi+0x1e0]
1008331d:	50                   	push   eax
1008331e:	e8 dd c3 0e 00       	call   0x1016f700
10083323:	83 c4 3c             	add    esp,0x3c
10083326:	8b 06                	mov    eax,DWORD PTR [esi]
10083328:	8b ce                	mov    ecx,esi
1008332a:	ff 50 2c             	call   DWORD PTR [eax+0x2c]
1008332d:	8b 85 58 ff ff ff    	mov    eax,DWORD PTR [ebp-0xa8]
10083333:	89 b3 04 01 00 00    	mov    DWORD PTR [ebx+0x104],esi
10083339:	85 c0                	test   eax,eax
1008333b:	0f 84 bf 00 00 00    	je     0x10083400
10083341:	56                   	push   esi
10083342:	8d 88 30 06 00 00    	lea    ecx,[eax+0x630]
10083348:	e8 f3 43 f9 ff       	call   0x10017740
1008334d:	8b 8d 58 ff ff ff    	mov    ecx,DWORD PTR [ebp-0xa8]
10083353:	eb 0e                	jmp    0x10083363
10083355:	8b 8d 58 ff ff ff    	mov    ecx,DWORD PTR [ebp-0xa8]
1008335b:	85 c9                	test   ecx,ecx
1008335d:	0f 84 9d 00 00 00    	je     0x10083400
10083363:	8b 49 04             	mov    ecx,DWORD PTR [ecx+0x4]
10083366:	8b 43 04             	mov    eax,DWORD PTR [ebx+0x4]
10083369:	ff b1 0c 02 00 00    	push   DWORD PTR [ecx+0x20c]
1008336f:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
10083376:	6a 00                	push   0x0
10083378:	ff 35 f0 65 22 10    	push   DWORD PTR ds:0x102265f0
1008337e:	6a 01                	push   0x1
10083380:	74 31                	je     0x100833b3
10083382:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
10083388:	6a 02                	push   0x2
1008338a:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10083390:	57                   	push   edi
10083391:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10083397:	83 c4 18             	add    esp,0x18
1008339a:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100833a0:	5f                   	pop    edi
100833a1:	5e                   	pop    esi
100833a2:	5b                   	pop    ebx
100833a3:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100833a6:	33 cd                	xor    ecx,ebp
100833a8:	e8 06 a8 0b 00       	call   0x1013dbb3
100833ad:	8b e5                	mov    esp,ebp
100833af:	5d                   	pop    ebp
100833b0:	c2 10 00             	ret    0x10
100833b3:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100833b9:	6a 01                	push   0x1
100833bb:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100833c1:	ff b5 54 ff ff ff    	push   DWORD PTR [ebp-0xac]
100833c7:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100833cd:	83 c4 18             	add    esp,0x18
100833d0:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100833d6:	5f                   	pop    edi
100833d7:	5e                   	pop    esi
100833d8:	5b                   	pop    ebx
100833d9:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
100833dc:	33 cd                	xor    ecx,ebp
100833de:	e8 d0 a7 0b 00       	call   0x1013dbb3
100833e3:	8b e5                	mov    esp,ebp
100833e5:	5d                   	pop    ebp
100833e6:	c2 10 00             	ret    0x10
100833e9:	ff b1 50 02 00 00    	push   DWORD PTR [ecx+0x250]
100833ef:	50                   	push   eax
100833f0:	68 18 e1 1b 10       	push   0x101be118
100833f5:	6a 01                	push   0x1
100833f7:	ff 15 3c 30 22 10    	call   DWORD PTR ds:0x1022303c
100833fd:	83 c4 10             	add    esp,0x10
10083400:	5f                   	pop    edi
10083401:	8b 4d fc             	mov    ecx,DWORD PTR [ebp-0x4]
10083404:	5e                   	pop    esi
10083405:	33 cd                	xor    ecx,ebp
10083407:	5b                   	pop    ebx
10083408:	e8 a6 a7 0b 00       	call   0x1013dbb3
1008340d:	8b e5                	mov    esp,ebp
1008340f:	5d                   	pop    ebp
10083410:	c2 10 00             	ret    0x10
