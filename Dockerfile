FROM ubuntu:22.04

RUN apt update && \
	apt install -y wget build-essential autoconf automake libtool

RUN mkdir /project
COPY src /project/src
COPY tests /project/tests
COPY Makefile /project/Makefile

RUN mkdir /project/tools/ && \
	cd /project/ && \
	wget \
	https://github.com/cpputest/cpputest/releases/download/latest-passing-build/cpputest-latest-79c066e.tar.gz && \
	tar xf cpputest-latest-79c066e.tar.gz && \
	mv cpputest-*/ tools/cpputest/ && \
	cd tools/cpputest/ && \
	autoreconf -i && \
	./configure && \
	make

# Execute script
ENTRYPOINT ["make", "test", "-C", "/project/"]
