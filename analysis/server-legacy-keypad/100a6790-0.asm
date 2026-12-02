
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

100a6790 <.text+0xa5790>:
100a6790:	55                   	push   ebp
100a6791:	8b ec                	mov    ebp,esp
100a6793:	83 ec 0c             	sub    esp,0xc
100a6796:	83 7d 08 00          	cmp    DWORD PTR [ebp+0x8],0x0
100a679a:	89 4d f8             	mov    DWORD PTR [ebp-0x8],ecx
100a679d:	0f 84 d1 01 00 00    	je     0x100a6974
100a67a3:	68 30 21 1a 10       	push   0x101a2130
100a67a8:	6a 00                	push   0x0
100a67aa:	e8 b1 1c 07 00       	call   0x10118460
100a67af:	83 c4 08             	add    esp,0x8
100a67b2:	85 c0                	test   eax,eax
100a67b4:	0f 84 ba 01 00 00    	je     0x100a6974
100a67ba:	53                   	push   ebx
100a67bb:	ff 70 04             	push   DWORD PTR [eax+0x4]
100a67be:	e8 1d be f6 ff       	call   0x100125e0
100a67c3:	8b d8                	mov    ebx,eax
100a67c5:	83 c4 04             	add    esp,0x4
100a67c8:	89 5d fc             	mov    DWORD PTR [ebp-0x4],ebx
100a67cb:	85 db                	test   ebx,ebx
100a67cd:	0f 84 a0 01 00 00    	je     0x100a6973
100a67d3:	56                   	push   esi
100a67d4:	ba 01 00 00 00       	mov    edx,0x1
100a67d9:	8d b3 e8 07 00 00    	lea    esi,[ebx+0x7e8]
100a67df:	89 55 08             	mov    DWORD PTR [ebp+0x8],edx
100a67e2:	57                   	push   edi
100a67e3:	8b c6                	mov    eax,esi
100a67e5:	8d 78 01             	lea    edi,[eax+0x1]
100a67e8:	8a 08                	mov    cl,BYTE PTR [eax]
100a67ea:	40                   	inc    eax
100a67eb:	84 c9                	test   cl,cl
100a67ed:	75 f9                	jne    0x100a67e8
100a67ef:	2b c7                	sub    eax,edi
100a67f1:	83 f8 01             	cmp    eax,0x1
100a67f4:	72 18                	jb     0x100a680e
100a67f6:	42                   	inc    edx
100a67f7:	81 c6 20 01 00 00    	add    esi,0x120
100a67fd:	89 55 08             	mov    DWORD PTR [ebp+0x8],edx
100a6800:	83 fa 10             	cmp    edx,0x10
100a6803:	7e de                	jle    0x100a67e3
100a6805:	5f                   	pop    edi
100a6806:	5e                   	pop    esi
100a6807:	5b                   	pop    ebx
100a6808:	8b e5                	mov    esp,ebp
100a680a:	5d                   	pop    ebp
100a680b:	c2 10 00             	ret    0x10
100a680e:	8d 04 d2             	lea    eax,[edx+edx*8]
100a6811:	c1 e0 05             	shl    eax,0x5
100a6814:	03 d8                	add    ebx,eax
100a6816:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100a681b:	89 83 c8 06 00 00    	mov    DWORD PTR [ebx+0x6c8],eax
100a6821:	8d b3 c8 06 00 00    	lea    esi,[ebx+0x6c8]
100a6827:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100a682e:	8d bb 88 06 00 00    	lea    edi,[ebx+0x688]
100a6834:	66 89 46 04          	mov    WORD PTR [esi+0x4],ax
100a6838:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100a683d:	89 07                	mov    DWORD PTR [edi],eax
100a683f:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100a6846:	66 89 47 04          	mov    WORD PTR [edi+0x4],ax
100a684a:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100a684f:	89 83 08 07 00 00    	mov    DWORD PTR [ebx+0x708],eax
100a6855:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100a685c:	66 89 83 0c 07 00 00 	mov    WORD PTR [ebx+0x70c],ax
100a6863:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100a6868:	89 83 38 07 00 00    	mov    DWORD PTR [ebx+0x738],eax
100a686e:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100a6875:	66 89 83 3c 07 00 00 	mov    WORD PTR [ebx+0x73c],ax
100a687c:	a1 f4 8c 1a 10       	mov    eax,ds:0x101a8cf4
100a6881:	89 5d f4             	mov    DWORD PTR [ebp-0xc],ebx
100a6884:	81 c3 78 07 00 00    	add    ebx,0x778
100a688a:	89 03                	mov    DWORD PTR [ebx],eax
100a688c:	0f b7 05 f8 8c 1a 10 	movzx  eax,WORD PTR ds:0x101a8cf8
100a6893:	66 89 43 04          	mov    WORD PTR [ebx+0x4],ax
100a6897:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100a689a:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a689d:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
100a68a3:	6a 00                	push   0x0
100a68a5:	ff 35 48 66 22 10    	push   DWORD PTR ds:0x10226648
100a68ab:	6a 01                	push   0x1
100a68ad:	ff 15 00 30 22 10    	call   DWORD PTR ds:0x10223000
100a68b3:	ff 75 08             	push   DWORD PTR [ebp+0x8]
100a68b6:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a68bc:	6a 01                	push   0x1
100a68be:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a68c4:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
100a68c7:	ff b0 40 20 00 00    	push   DWORD PTR [eax+0x2040]
100a68cd:	ff 15 10 30 22 10    	call   DWORD PTR ds:0x10223010
100a68d3:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
100a68d6:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
100a68d9:	ff b0 48 02 00 00    	push   DWORD PTR [eax+0x248]
100a68df:	ff 15 08 30 22 10    	call   DWORD PTR ds:0x10223008
100a68e5:	56                   	push   esi
100a68e6:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a68ec:	8b 75 f4             	mov    esi,DWORD PTR [ebp-0xc]
100a68ef:	8d 86 d8 06 00 00    	lea    eax,[esi+0x6d8]
100a68f5:	50                   	push   eax
100a68f6:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a68fc:	8d 86 e8 06 00 00    	lea    eax,[esi+0x6e8]
100a6902:	50                   	push   eax
100a6903:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6909:	8d 86 f8 06 00 00    	lea    eax,[esi+0x6f8]
100a690f:	50                   	push   eax
100a6910:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6916:	57                   	push   edi
100a6917:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a691d:	8d 86 98 06 00 00    	lea    eax,[esi+0x698]
100a6923:	50                   	push   eax
100a6924:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a692a:	8d 86 a8 06 00 00    	lea    eax,[esi+0x6a8]
100a6930:	50                   	push   eax
100a6931:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6937:	8d 86 b8 06 00 00    	lea    eax,[esi+0x6b8]
100a693d:	50                   	push   eax
100a693e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6944:	83 c4 40             	add    esp,0x40
100a6947:	8d 86 08 07 00 00    	lea    eax,[esi+0x708]
100a694d:	50                   	push   eax
100a694e:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6954:	8d 86 38 07 00 00    	lea    eax,[esi+0x738]
100a695a:	50                   	push   eax
100a695b:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6961:	53                   	push   ebx
100a6962:	ff 15 20 30 22 10    	call   DWORD PTR ds:0x10223020
100a6968:	83 c4 0c             	add    esp,0xc
100a696b:	ff 15 04 30 22 10    	call   DWORD PTR ds:0x10223004
100a6971:	5f                   	pop    edi
100a6972:	5e                   	pop    esi
100a6973:	5b                   	pop    ebx
100a6974:	8b e5                	mov    esp,ebp
100a6976:	5d                   	pop    ebp
100a6977:	c2 10 00             	ret    0x10
