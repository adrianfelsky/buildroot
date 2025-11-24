cp $BASE_DIR/../custom-scripts/S60announce $BASE_DIR/target/etc/init.d
chmod +x $BASE_DIR/target/etc/init.d/S60announce

cp $BASE_DIR/../custom-scripts/announced.sh $BASE_DIR/target/usr/bin
chmod +x $BASE_DIR/target/usr/bin/announced.sh
#Compile the syscall_test.c
BUILDROOT_DIR=$BASE_DIR/..
COMPILER=$BUILDROOT_DIR/output/host/bin/arm-linux-gnueabihf-gcc
$COMPILER -o $BUILDROOT_DIR/output/target/bin/syscall_test $BUILDROOT_DIR/custom-scripts/syscall_test.c