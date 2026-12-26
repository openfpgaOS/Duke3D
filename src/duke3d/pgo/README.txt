Execution profile of Duke Nukem 3D

pgo/duke3d-profile/ holds GCC 13.2 counter files (.gcda), one per source file. The build compiles every file with its
counters: GCC then knows which branches are taken, which functions are hot and which code hardly ever runs. The files
contain execution counts, no data from the GRP and no executable code.

Training: the app simulator (qsim) plays DEMO2.DMO and DEMO3.DMO of DUKE3D.GRP, 2500 pictures each. Test: DEMO1.DMO,
which the training did not use. Effect on it: 6.6% less CPU time (simulated). All 2000 pictures are the same.

The object names in the counter files start with /duke3d-profile/, a made-up path. GCC mixes the object name into the
profile IDs of static functions; training and use both pass this name with -dumpdir, so a build gives the same code in
any folder. No such folder is needed.

After a change of the source: a changed function is compiled without its counters and GCC warns about it
(-Wcoverage-mismatch). The code stays correct, only this function loses the gain. Train again after larger changes or
with another compiler version:

  bash tools/pgo/train.sh QSIM DATA_DIR

It builds with PGO_TRAIN=1 into .obj/duke3d-train (pgo_train.c prints the counters at the end), plays the demos,
merges the counters and prints the new folder. The simulator is openfpgaSDK/tools/qsim with a few more
system calls that are not in the SDK yet. "make PGO=0" builds without the profile.

"make BENCH=1" builds the released code plus the hook that starts a given demo (argument 1), to compare builds in the
simulator. The released program contains nothing of pgo_train.c.
