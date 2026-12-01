
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10074030 <.text+0x73030>:
10074030:	55                   	push   ebp
10074031:	8b ec                	mov    ebp,esp
10074033:	83 ec 08             	sub    esp,0x8
10074036:	53                   	push   ebx
10074037:	56                   	push   esi
10074038:	57                   	push   edi
10074039:	68 80 a8 1b 10       	push   0x101ba880
1007403e:	6a 00                	push   0x0
10074040:	e8 1b 44 0a 00       	call   0x10118460
10074045:	68 90 a8 1b 10       	push   0x101ba890
1007404a:	6a 00                	push   0x0
1007404c:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
1007404f:	e8 0c 44 0a 00       	call   0x10118460
10074054:	68 a0 a8 1b 10       	push   0x101ba8a0
10074059:	6a 00                	push   0x0
1007405b:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
1007405e:	e8 fd 43 0a 00       	call   0x10118460
10074063:	68 ac a8 1b 10       	push   0x101ba8ac
10074068:	6a 00                	push   0x0
1007406a:	8b d8                	mov    ebx,eax
1007406c:	e8 ef 43 0a 00       	call   0x10118460
10074071:	68 b8 a8 1b 10       	push   0x101ba8b8
10074076:	6a 00                	push   0x0
10074078:	8b f8                	mov    edi,eax
1007407a:	e8 e1 43 0a 00       	call   0x10118460
1007407f:	8b f0                	mov    esi,eax
10074081:	83 c4 28             	add    esp,0x28
10074084:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
10074087:	85 c0                	test   eax,eax
10074089:	0f 84 8d 00 00 00    	je     0x1007411c
1007408f:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
10074093:	0f 84 83 00 00 00    	je     0x1007411c
10074099:	85 db                	test   ebx,ebx
1007409b:	74 7f                	je     0x1007411c
1007409d:	85 ff                	test   edi,edi
1007409f:	74 7b                	je     0x1007411c
100740a1:	85 f6                	test   esi,esi
100740a3:	74 77                	je     0x1007411c
100740a5:	ff 70 04             	push   DWORD PTR [eax+0x4]
100740a8:	e8 a3 fd ff ff       	call   0x10073e50
100740ad:	83 c4 04             	add    esp,0x4
100740b0:	83 b8 00 01 00 00 02 	cmp    DWORD PTR [eax+0x100],0x2
100740b7:	75 63                	jne    0x1007411c
100740b9:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100740bc:	ff 70 04             	push   DWORD PTR [eax+0x4]
100740bf:	e8 ec fd ff ff       	call   0x10073eb0
100740c4:	83 c4 04             	add    esp,0x4
100740c7:	83 b8 00 01 00 00 01 	cmp    DWORD PTR [eax+0x100],0x1
100740ce:	75 4c                	jne    0x1007411c
100740d0:	ff 73 04             	push   DWORD PTR [ebx+0x4]
100740d3:	e8 38 fe ff ff       	call   0x10073f10
100740d8:	83 c4 04             	add    esp,0x4
100740db:	83 b8 00 01 00 00 01 	cmp    DWORD PTR [eax+0x100],0x1
100740e2:	75 38                	jne    0x1007411c
100740e4:	ff 77 04             	push   DWORD PTR [edi+0x4]
100740e7:	e8 84 fe ff ff       	call   0x10073f70
100740ec:	83 c4 04             	add    esp,0x4
100740ef:	83 b8 00 01 00 00 04 	cmp    DWORD PTR [eax+0x100],0x4
100740f6:	75 24                	jne    0x1007411c
100740f8:	68 30 21 1a 10       	push   0x101a2130
100740fd:	6a 00                	push   0x0
100740ff:	e8 5c 43 0a 00       	call   0x10118460
10074104:	8b 16                	mov    edx,DWORD PTR [esi]
10074106:	83 c4 04             	add    esp,0x4
10074109:	8b ce                	mov    ecx,esi
1007410b:	c7 04 24 00 00 00 00 	mov    DWORD PTR [esp],0x0
10074112:	6a 03                	push   0x3
10074114:	50                   	push   eax
10074115:	50                   	push   eax
10074116:	ff 92 e8 00 00 00    	call   DWORD PTR [edx+0xe8]
1007411c:	5f                   	pop    edi
1007411d:	5e                   	pop    esi
1007411e:	5b                   	pop    ebx
1007411f:	8b e5                	mov    esp,ebp
10074121:	5d                   	pop    ebp
10074122:	c3                   	ret
