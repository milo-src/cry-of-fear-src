
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10024860 <.text+0x23860>:
10024860:	55                   	push   ebp
10024861:	8b ec                	mov    ebp,esp
10024863:	56                   	push   esi
10024864:	8b f1                	mov    esi,ecx
10024866:	f6 86 ec 02 00 00 80 	test   BYTE PTR [esi+0x2ec],0x80
1002486d:	74 1c                	je     0x1002488b
1002486f:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10024872:	e8 f9 63 06 00       	call   0x1008ac70
10024877:	85 c0                	test   eax,eax
10024879:	0f 84 3e 01 00 00    	je     0x100249bd
1002487f:	8b ce                	mov    ecx,esi
10024881:	e8 ba 30 06 00       	call   0x10087940
10024886:	5e                   	pop    esi
10024887:	5d                   	pop    ebp
10024888:	c2 08 00             	ret    0x8
1002488b:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
1002488e:	8b 80 0c 02 00 00    	mov    eax,DWORD PTR [eax+0x20c]
10024894:	85 c0                	test   eax,eax
10024896:	75 0e                	jne    0x100248a6
10024898:	50                   	push   eax
10024899:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
1002489f:	83 c4 04             	add    esp,0x4
100248a2:	85 c0                	test   eax,eax
100248a4:	74 4a                	je     0x100248f0
100248a6:	57                   	push   edi
100248a7:	8b 78 7c             	mov    edi,DWORD PTR [eax+0x7c]
100248aa:	85 ff                	test   edi,edi
100248ac:	74 41                	je     0x100248ef
100248ae:	8b 07                	mov    eax,DWORD PTR [edi]
100248b0:	8b cf                	mov    ecx,edi
100248b2:	ff 90 d0 00 00 00    	call   DWORD PTR [eax+0xd0]
100248b8:	85 c0                	test   eax,eax
100248ba:	74 33                	je     0x100248ef
100248bc:	f7 86 00 02 00 00 00 	test   DWORD PTR [esi+0x200],0x4000000
100248c3:	00 00 04 
100248c6:	74 08                	je     0x100248d0
100248c8:	ff 87 70 06 00 00    	inc    DWORD PTR [edi+0x670]
100248ce:	eb 06                	jmp    0x100248d6
100248d0:	ff 87 74 06 00 00    	inc    DWORD PTR [edi+0x674]
100248d6:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100248d9:	57                   	push   edi
100248da:	8b 08                	mov    ecx,DWORD PTR [eax]
100248dc:	a1 88 31 22 10       	mov    eax,ds:0x10223188
100248e1:	03 88 98 00 00 00    	add    ecx,DWORD PTR [eax+0x98]
100248e7:	51                   	push   ecx
100248e8:	8b ce                	mov    ecx,esi
100248ea:	e8 d1 a6 09 00       	call   0x100befc0
100248ef:	5f                   	pop    edi
100248f0:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
100248f3:	81 8e ec 02 00 00 80 	or     DWORD PTR [esi+0x2ec],0x80
100248fa:	00 00 00 
100248fd:	6a 64                	push   0x64
100248ff:	6a 00                	push   0x0
10024901:	83 ec 08             	sub    esp,0x8
10024904:	c7 44 24 04 cd cc 4c 	mov    DWORD PTR [esp+0x4],0x3f4ccccd
1002490b:	3f 
1002490c:	c7 04 24 00 00 80 3f 	mov    DWORD PTR [esp],0x3f800000
10024913:	68 68 40 1a 10       	push   0x101a4068
10024918:	6a 01                	push   0x1
1002491a:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10024920:	e8 cb 80 0d 00       	call   0x100fc9f0
10024925:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024928:	83 c4 1c             	add    esp,0x1c
1002492b:	81 8e 80 01 00 00 00 	or     DWORD PTR [esi+0x180],0x100
10024932:	01 00 00 
10024935:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
1002493c:	00 00 00 
1002493f:	8b 80 9c 01 00 00    	mov    eax,DWORD PTR [eax+0x19c]
10024945:	85 c0                	test   eax,eax
10024947:	75 0e                	jne    0x10024957
10024949:	50                   	push   eax
1002494a:	ff 15 5c 30 22 10    	call   DWORD PTR ds:0x1022305c
10024950:	83 c4 04             	add    esp,0x4
10024953:	85 c0                	test   eax,eax
10024955:	74 0f                	je     0x10024966
10024957:	8b 48 7c             	mov    ecx,DWORD PTR [eax+0x7c]
1002495a:	85 c9                	test   ecx,ecx
1002495c:	74 08                	je     0x10024966
1002495e:	8b 01                	mov    eax,DWORD PTR [ecx]
10024960:	ff 76 04             	push   DWORD PTR [esi+0x4]
10024963:	ff 50 54             	call   DWORD PTR [eax+0x54]
10024966:	ff 75 0c             	push   DWORD PTR [ebp+0xc]
10024969:	8b ce                	mov    ecx,esi
1002496b:	e8 00 63 06 00       	call   0x1008ac70
10024970:	85 c0                	test   eax,eax
10024972:	0f 85 07 ff ff ff    	jne    0x1002487f
10024978:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002497b:	f6 80 a8 01 00 00 20 	test   BYTE PTR [eax+0x1a8],0x20
10024982:	74 14                	je     0x10024998
10024984:	8b 06                	mov    eax,DWORD PTR [esi]
10024986:	8b ce                	mov    ecx,esi
10024988:	c7 46 7c 00 00 00 00 	mov    DWORD PTR [esi+0x7c],0x0
1002498f:	ff 90 44 01 00 00    	call   DWORD PTR [eax+0x144]
10024995:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
10024998:	f3 0f 10 05 20 b0 1a 	movss  xmm0,DWORD PTR ds:0x101ab020
1002499f:	10 
100249a0:	0f 2f 80 64 01 00 00 	comiss xmm0,DWORD PTR [eax+0x164]
100249a7:	76 0a                	jbe    0x100249b3
100249a9:	c7 80 64 01 00 00 00 	mov    DWORD PTR [eax+0x164],0x0
100249b0:	00 00 00 
100249b3:	c7 86 28 02 00 00 08 	mov    DWORD PTR [esi+0x228],0x8
100249ba:	00 00 00 
100249bd:	5e                   	pop    esi
100249be:	5d                   	pop    ebp
100249bf:	c2 08 00             	ret    0x8
