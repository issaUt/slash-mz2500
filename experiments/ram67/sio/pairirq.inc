; R5 capability in low common RAM, paired ROM/RAM only.
pair_attach:
 xor a
 ld (pair_mode),a
 ld hl,(02f0h)
 ld a,h
 cp 35h
 jr nz,pair_absent
 ld a,l
 cp 52h
 jr nz,pair_absent
 ld a,1
 ld (pair_mode),a
 ld a,i
 cp 2
 jr nz,pair_absent
 ld hl,(02f2h)
 ld a,h
 or l
 jr z,pair_install
 ld a,h
 cp 46h
 jr nz,pair_absent
 ld a,l
 cp 80h
 jr nz,pair_absent
 ld a,(si_users)
 or a
 jr z,pair_absent
 inc a
 ld (si_users),a
 xor a
 ret
pair_install:
 ld (mi_prior),hl
 ld hl,4680h
 ld (02f2h),hl
 ld a,1
 ld (si_users),a
 xor a
 ret
pair_absent:
 scf
 ret
pair_detach:
 ld hl,si_users
 dec (hl)
 ret nz
 ld hl,(02f2h)
 ld a,h
 cp 46h
 ret nz
 ld a,l
 cp 80h
 ret nz
 ld hl,(mi_prior)
 ld (02f2h),hl
 xor a
 ld (pair_mode),a
 ret
pair_mode: db 0
