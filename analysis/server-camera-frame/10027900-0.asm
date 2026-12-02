
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

10027900 <.text+0x26900>:
10027900:	55                   	push   ebp
10027901:	8b ec                	mov    ebp,esp
10027903:	51                   	push   ecx
10027904:	56                   	push   esi
10027905:	8b f1                	mov    esi,ecx
10027907:	e8 14 32 0f 00       	call   0x1011ab20
1002790c:	f3 0f 10 86 d8 01 00 	movss  xmm0,DWORD PTR [esi+0x1d8]
10027913:	00 
10027914:	d9 5d fc             	fstp   DWORD PTR [ebp-0x4]
10027917:	0f 2f 45 fc          	comiss xmm0,DWORD PTR [ebp-0x4]
1002791b:	77 73                	ja     0x10027990
1002791d:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027922:	f3 0f 10 86 cc 01 00 	movss  xmm0,DWORD PTR [esi+0x1cc]
10027929:	00 
1002792a:	f3 0f 10 08          	movss  xmm1,DWORD PTR [eax]
1002792e:	0f 2f c1             	comiss xmm0,xmm1
10027931:	77 5d                	ja     0x10027990
10027933:	f3 0f 10 86 d0 01 00 	movss  xmm0,DWORD PTR [esi+0x1d0]
1002793a:	00 
1002793b:	0f 2f c1             	comiss xmm0,xmm1
1002793e:	77 50                	ja     0x10027990
10027940:	83 be 28 01 00 00 00 	cmp    DWORD PTR [esi+0x128],0x0
10027947:	75 47                	jne    0x10027990
10027949:	8b 06                	mov    eax,DWORD PTR [esi]
1002794b:	8b ce                	mov    ecx,esi
1002794d:	6a 00                	push   0x0
1002794f:	6a 01                	push   0x1
10027951:	6a 00                	push   0x0
10027953:	ff 90 98 01 00 00    	call   DWORD PTR [eax+0x198]
10027959:	8b 86 60 01 00 00    	mov    eax,DWORD PTR [esi+0x160]
1002795f:	8b 40 04             	mov    eax,DWORD PTR [eax+0x4]
10027962:	ff b0 1c 02 00 00    	push   DWORD PTR [eax+0x21c]
10027968:	8b 46 04             	mov    eax,DWORD PTR [esi+0x4]
1002796b:	ff b0 0c 02 00 00    	push   DWORD PTR [eax+0x20c]
10027971:	ff 15 70 30 22 10    	call   DWORD PTR ds:0x10223070
10027977:	83 c4 04             	add    esp,0x4
1002797a:	50                   	push   eax
1002797b:	e8 10 7a fe ff       	call   0x1000f390
10027980:	a1 88 31 22 10       	mov    eax,ds:0x10223188
10027985:	83 c4 08             	add    esp,0x8
10027988:	d8 00                	fadd   DWORD PTR [eax]
1002798a:	d9 9e d8 01 00 00    	fstp   DWORD PTR [esi+0x1d8]
10027990:	5e                   	pop    esi
10027991:	8b e5                	mov    esp,ebp
10027993:	5d                   	pop    ebp
10027994:	c3                   	ret
