# qsim app profile: Duke Nukem 3D (openfpgaOS port), used to train profile-guided builds
name         = Duke3D
elf_name     = duke3d.elf
default_args =
error_line   = OUT OF MEMORY
slot = 1  os.bin      stub:127492
slot = 2  duke3d.ini  config:duke3d.ini.in
slot = 3  duke3d.elf  stub:1221308
slot = 4  duke3d.grp  data:duke3d.grp
slot = 5  bank.ofsf   data:bank.ofsf
slot = 9  duke3d.cfg  nv
slot = 10 duke3d_0.sav nv
slot = 20 DEMO1.DMO data:demo1.dmo
slot = 21 DEMO2.DMO data:demo2.dmo
slot = 22 DEMO3.DMO data:demo3.dmo
