NAME    := asus-bluetooth-fix
VERSION := 1.0.0
TOPDIR  := $(HOME)/rpmbuild

SOURCES := fix_bluetooth.sh scan_bluetooth.sh README.md LICENSE

.PHONY: tarball rpm clean

tarball:
	tar czf $(TOPDIR)/SOURCES/$(NAME)-$(VERSION).tar.gz \
		--transform='s,^,$(NAME)-$(VERSION)/,' \
		$(SOURCES)

rpm: tarball
	cp $(NAME).spec $(TOPDIR)/SPECS/
	rpmbuild -ba $(TOPDIR)/SPECS/$(NAME).spec

clean:
	rm -f $(TOPDIR)/SOURCES/$(NAME)-$(VERSION).tar.gz
	rm -f $(TOPDIR)/SPECS/$(NAME).spec
