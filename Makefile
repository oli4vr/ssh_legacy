all: ssl zlib bsd ssh pkg

ssl:
	/bin/bash build-ssl.sh

zlib:
	/bin/bash build-zlib.sh

bsd:
	/bin/bash build-bsd.sh

ssh:
	/bin/bash build-ssh.sh

pkg:
	/bin/bash build-pkg.sh

clean:
	rm -rf /opt/ssh-legacy build dist

superclean:
	rm -rf /opt/ssh-legacy build dist
	rm -rf *.rpm
