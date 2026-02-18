#!/bin/bash
rm -rf rpmbuild 2>/dev/null
rpmbuild --define "_sourcedir $(pwd)" --define "_topdir $(pwd)/rpmbuild" -bb ssh-legacy.spec
mv rpmbuild/RPMS/x86_64/ssh-legacy-*.rpm .
cp ssh-legacy-*.rpm ~/ 
rm -rf rpmbuild 2>/dev/null
