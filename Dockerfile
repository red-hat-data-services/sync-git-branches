FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

RUN rpm -e --nodeps curl-minimal && \
	microdnf install -y \
	bash \
	git \
	curl \
	jq \
	openssh-clients && \
	microdnf clean all

WORKDIR /script

ADD *.sh /script
RUN chmod 555 /script/*.sh
ADD known_hosts /script

ENTRYPOINT ["/script/entrypoint.sh"]
