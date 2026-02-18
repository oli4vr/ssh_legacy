Name:           ssh-legacy
Version:        8
Release:        4
Summary:        legacy ssh daemon
License:        GPT
URL:            https://github.com/oli4vr/ssh-legacy
BuildRoot:      %{_tmppath}/%{name}-build

%description
legacy ssh daemon

%prep
rm -rf %{buildroot}
cp -ar /opt/ssh-legacy ssh-legacy
tar -c ssh-legacy >ssh-legacy.tar.gz
rm -rf ssh-legacy
cp %{_sourcedir}/sshd_legacy.service .
cp %{_sourcedir}/sshd_config_legacy .

%build
# Nothing to build

%install
mkdir -p %{buildroot}/opt
mkdir -p %{buildroot}/etc/systemd/system
mkdir -p %{buildroot}/etc/ssh
tar -x -C %{buildroot}/opt <ssh-legacy.tar.gz
install -m 0644 sshd_legacy.service %{buildroot}/etc/systemd/system
install -m 0600 sshd_config_legacy %{buildroot}/etc/ssh

%clean
rm -rf %{buildroot}

%files
%defattr(-,root,root)
/opt/ssh-legacy/
/etc/systemd/system/sshd_legacy.service
/etc/ssh/sshd_config_legacy

%post
/usr/bin/systemctl daemon-reload

%preun
/usr/bin/systemctl stop sshd_legacy.service
/usr/bin/systemctl disable sshd_legacy.service
