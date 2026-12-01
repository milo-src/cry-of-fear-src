
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10062090 <.text+0x61090>:
10062090:	55                   	push   ebp
10062091:	8b ec                	mov    ebp,esp
10062093:	83 ec 18             	sub    esp,0x18
10062096:	53                   	push   ebx
10062097:	56                   	push   esi
10062098:	68 a4 86 1a 10       	push   0x101a86a4
1006209d:	6a 00                	push   0x0
1006209f:	8b d9                	mov    ebx,ecx
100620a1:	e8 ba 63 0b 00       	call   0x10118460
100620a6:	8b f0                	mov    esi,eax
100620a8:	83 c4 08             	add    esp,0x8
100620ab:	85 f6                	test   esi,esi
100620ad:	0f 84 84 02 00 00    	je     0x10062337
100620b3:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100620b6:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100620bd:	0f 84 74 02 00 00    	je     0x10062337
100620c3:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
100620ca:	74 2a                	je     0x100620f6
100620cc:	8d 45 e8             	lea    eax,[ebp-0x18]
100620cf:	8b ce                	mov    ecx,esi
100620d1:	50                   	push   eax
100620d2:	8d 45 f4             	lea    eax,[ebp-0xc]
100620d5:	50                   	push   eax
100620d6:	6a 00                	push   0x0
100620d8:	e8 e3 c6 fa ff       	call   0x1000e7c0
100620dd:	8d 45 f4             	lea    eax,[ebp-0xc]
100620e0:	50                   	push   eax
100620e1:	e8 aa 81 0b 00       	call   0x1011a290
100620e6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100620e9:	83 c4 04             	add    esp,0x4
100620ec:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
100620f3:	00 00 00 
100620f6:	68 b4 86 1a 10       	push   0x101a86b4
100620fb:	6a 00                	push   0x0
100620fd:	e8 5e 63 0b 00       	call   0x10118460
10062102:	8b f0                	mov    esi,eax
10062104:	83 c4 08             	add    esp,0x8
10062107:	85 f6                	test   esi,esi
10062109:	0f 84 28 02 00 00    	je     0x10062337
1006210f:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062112:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
10062119:	0f 84 18 02 00 00    	je     0x10062337
1006211f:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
10062126:	74 2a                	je     0x10062152
10062128:	8d 45 e8             	lea    eax,[ebp-0x18]
1006212b:	8b ce                	mov    ecx,esi
1006212d:	50                   	push   eax
1006212e:	8d 45 f4             	lea    eax,[ebp-0xc]
10062131:	50                   	push   eax
10062132:	6a 00                	push   0x0
10062134:	e8 87 c6 fa ff       	call   0x1000e7c0
10062139:	8d 45 f4             	lea    eax,[ebp-0xc]
1006213c:	50                   	push   eax
1006213d:	e8 4e 81 0b 00       	call   0x1011a290
10062142:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062145:	83 c4 04             	add    esp,0x4
10062148:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
1006214f:	00 00 00 
10062152:	68 d0 86 1a 10       	push   0x101a86d0
10062157:	6a 00                	push   0x0
10062159:	e8 02 63 0b 00       	call   0x10118460
1006215e:	8b f0                	mov    esi,eax
10062160:	83 c4 08             	add    esp,0x8
10062163:	85 f6                	test   esi,esi
10062165:	0f 84 cc 01 00 00    	je     0x10062337
1006216b:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1006216e:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
10062175:	0f 84 bc 01 00 00    	je     0x10062337
1006217b:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
10062182:	74 2a                	je     0x100621ae
10062184:	8d 45 e8             	lea    eax,[ebp-0x18]
10062187:	8b ce                	mov    ecx,esi
10062189:	50                   	push   eax
1006218a:	8d 45 f4             	lea    eax,[ebp-0xc]
1006218d:	50                   	push   eax
1006218e:	6a 00                	push   0x0
10062190:	e8 2b c6 fa ff       	call   0x1000e7c0
10062195:	8d 45 f4             	lea    eax,[ebp-0xc]
10062198:	50                   	push   eax
10062199:	e8 f2 80 0b 00       	call   0x1011a290
1006219e:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100621a1:	83 c4 04             	add    esp,0x4
100621a4:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
100621ab:	00 00 00 
100621ae:	68 ec 86 1a 10       	push   0x101a86ec
100621b3:	6a 00                	push   0x0
100621b5:	e8 a6 62 0b 00       	call   0x10118460
100621ba:	8b f0                	mov    esi,eax
100621bc:	83 c4 08             	add    esp,0x8
100621bf:	85 f6                	test   esi,esi
100621c1:	0f 84 70 01 00 00    	je     0x10062337
100621c7:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100621ca:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
100621d1:	0f 84 60 01 00 00    	je     0x10062337
100621d7:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
100621de:	74 2a                	je     0x1006220a
100621e0:	8d 45 e8             	lea    eax,[ebp-0x18]
100621e3:	8b ce                	mov    ecx,esi
100621e5:	50                   	push   eax
100621e6:	8d 45 f4             	lea    eax,[ebp-0xc]
100621e9:	50                   	push   eax
100621ea:	6a 00                	push   0x0
100621ec:	e8 cf c5 fa ff       	call   0x1000e7c0
100621f1:	8d 45 f4             	lea    eax,[ebp-0xc]
100621f4:	50                   	push   eax
100621f5:	e8 96 80 0b 00       	call   0x1011a290
100621fa:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100621fd:	83 c4 04             	add    esp,0x4
10062200:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10062207:	00 00 00 
1006220a:	68 10 64 1b 10       	push   0x101b6410
1006220f:	6a 00                	push   0x0
10062211:	e8 4a 62 0b 00       	call   0x10118460
10062216:	8b f0                	mov    esi,eax
10062218:	83 c4 08             	add    esp,0x8
1006221b:	85 f6                	test   esi,esi
1006221d:	0f 84 14 01 00 00    	je     0x10062337
10062223:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062226:	83 b8 48 02 00 00 00 	cmp    DWORD PTR [eax+0x248],0x0
1006222d:	0f 84 04 01 00 00    	je     0x10062337
10062233:	83 b8 4c 02 00 00 00 	cmp    DWORD PTR [eax+0x24c],0x0
1006223a:	74 2a                	je     0x10062266
1006223c:	8d 45 e8             	lea    eax,[ebp-0x18]
1006223f:	8b ce                	mov    ecx,esi
10062241:	50                   	push   eax
10062242:	8d 45 f4             	lea    eax,[ebp-0xc]
10062245:	50                   	push   eax
10062246:	6a 00                	push   0x0
10062248:	e8 73 c5 fa ff       	call   0x1000e7c0
1006224d:	8d 45 f4             	lea    eax,[ebp-0xc]
10062250:	50                   	push   eax
10062251:	e8 3a 80 0b 00       	call   0x1011a290
10062256:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10062259:	83 c4 04             	add    esp,0x4
1006225c:	c7 80 4c 02 00 00 00 	mov    DWORD PTR [eax+0x24c],0x0
10062263:	00 00 00 
10062266:	68 30 21 1a 10       	push   0x101a2130
1006226b:	6a 00                	push   0x0
1006226d:	e8 ee 61 0b 00       	call   0x10118460
10062272:	8b f0                	mov    esi,eax
10062274:	83 c4 08             	add    esp,0x8
10062277:	85 f6                	test   esi,esi
10062279:	0f 84 b8 00 00 00    	je     0x10062337
1006227f:	57                   	push   edi
10062280:	6a 00                	push   0x0
10062282:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062285:	e8 56 03 fb ff       	call   0x100125e0
1006228a:	83 c4 04             	add    esp,0x4
1006228d:	8d 88 78 03 00 00    	lea    ecx,[eax+0x378]
10062293:	e8 a8 54 fb ff       	call   0x10017740
10062298:	68 20 64 1b 10       	push   0x101b6420
1006229d:	6a 00                	push   0x0
1006229f:	e8 bc 61 0b 00       	call   0x10118460
100622a4:	8b f8                	mov    edi,eax
100622a6:	83 c4 08             	add    esp,0x8
100622a9:	85 ff                	test   edi,edi
100622ab:	0f 84 85 00 00 00    	je     0x10062336
100622b1:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100622b4:	51                   	push   ecx
100622b5:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
100622bc:	6a 03                	push   0x3
100622be:	8b 88 cc 01 00 00    	mov    ecx,DWORD PTR [eax+0x1cc]
100622c4:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100622c9:	53                   	push   ebx
100622ca:	56                   	push   esi
100622cb:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100622d1:	51                   	push   ecx
100622d2:	e8 19 fd 09 00       	call   0x10101ff0
100622d7:	8b 47 04             	mov    eax,DWORD PTR [edi+0x4]
100622da:	c7 80 48 02 00 00 01 	mov    DWORD PTR [eax+0x248],0x1
100622e1:	00 00 00 
100622e4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100622e7:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
100622ed:	50                   	push   eax
100622ee:	50                   	push   eax
100622ef:	e8 8c 4e 0b 00       	call   0x10117180
100622f4:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100622f7:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100622fd:	6a 00                	push   0x0
100622ff:	ff 35 94 65 22 10    	push   DWORD PTR ds:0x10226594
10062305:	6a 01                	push   0x1
10062307:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
1006230d:	6a 00                	push   0x0
1006230f:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
10062315:	83 c4 30             	add    esp,0x30
10062318:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
1006231e:	6a 00                	push   0x0
10062320:	ff 76 04             	push   DWORD PTR [esi+0x4]
10062323:	e8 b8 02 fb ff       	call   0x100125e0
10062328:	83 c4 04             	add    esp,0x4
1006232b:	8d 88 78 03 00 00    	lea    ecx,[eax+0x378]
10062331:	e8 0a 54 fb ff       	call   0x10017740
10062336:	5f                   	pop    edi
10062337:	5e                   	pop    esi
10062338:	5b                   	pop    ebx
10062339:	8b e5                	mov    esp,ebp
1006233b:	5d                   	pop    ebp
1006233c:	c3                   	ret
