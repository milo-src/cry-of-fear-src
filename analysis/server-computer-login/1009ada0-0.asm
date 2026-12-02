
D:\Steam\steamapps\common\Cry of Fear\cryoffear\cl_dlls\hl.dll:     file format pei-i386


Disassembly of section .text:

1009ada0 <.text+0x99da0>:
1009ada0:	55                   	push   ebp
1009ada1:	8b ec                	mov    ebp,esp
1009ada3:	56                   	push   esi
1009ada4:	57                   	push   edi
1009ada5:	8b 7d 08             	mov    edi,DWORD PTR [ebp+0x8]
1009ada8:	8b f1                	mov    esi,ecx
1009adaa:	57                   	push   edi
1009adab:	e8 50 d2 f7 ff       	call   0x10018000
1009adb0:	85 c0                	test   eax,eax
1009adb2:	75 06                	jne    0x1009adba
1009adb4:	5f                   	pop    edi
1009adb5:	5e                   	pop    esi
1009adb6:	5d                   	pop    ebp
1009adb7:	c2 04 00             	ret    0x4
1009adba:	8b 4e 04             	mov    ecx,DWORD PTR [esi+0x4]
1009adbd:	a1 88 31 22 10       	mov    eax,ds:0x10223188
1009adc2:	6a 02                	push   0x2
1009adc4:	68 0c 42 21 10       	push   0x1021420c
1009adc9:	8b 91 d0 01 00 00    	mov    edx,DWORD PTR [ecx+0x1d0]
1009adcf:	8b 80 98 00 00 00    	mov    eax,DWORD PTR [eax+0x98]
1009add5:	56                   	push   esi
1009add6:	68 e8 63 1c 10       	push   0x101c63e8
1009addb:	85 d2                	test   edx,edx
1009addd:	74 10                	je     0x1009adef
1009addf:	03 c2                	add    eax,edx
1009ade1:	8b cf                	mov    ecx,edi
1009ade3:	50                   	push   eax
1009ade4:	e8 d7 ff 07 00       	call   0x1011adc0
1009ade9:	5f                   	pop    edi
1009adea:	5e                   	pop    esi
1009adeb:	5d                   	pop    ebp
1009adec:	c2 04 00             	ret    0x4
1009adef:	03 01                	add    eax,DWORD PTR [ecx]
1009adf1:	8b cf                	mov    ecx,edi
1009adf3:	50                   	push   eax
1009adf4:	e8 c7 ff 07 00       	call   0x1011adc0
1009adf9:	5f                   	pop    edi
1009adfa:	5e                   	pop    esi
1009adfb:	5d                   	pop    ebp
1009adfc:	c2 04 00             	ret    0x4
