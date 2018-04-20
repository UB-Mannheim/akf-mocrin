# docker build -t mocrin .
# docker run -it -v `PWD`:/home/developer/coding/mocrin  mocrin

FROM ubuntu:18.04
ENV PYTHONIOENCODING utf8
COPY  requirements.txt /tmp/
ENV DEBIAN_FRONTEND noninteractive
ENV DEBCONF_NONINTERACTIVE_SEEN true

RUN apt-get update && apt-get install --no-install-recommends -y \
  apt-utils python python-setuptools python-pip python-tk python-dev \
  python3 python3-dev python3-pip python3-setuptools python3-tk\
  gcc git openssh-client libutf8proc-dev build-essential wget \
  libleptonica-dev autoconf automake libtool \
  autoconf-archive pkg-config libpng-dev libjpeg8-dev libtiff5-dev  zlib1g-dev && \
  pip3 install --upgrade wheel && \
  pip3 install -r ./tmp/requirements.txt cython&&\
  pip install --upgrade wheel && \
  pip install -r ./tmp/requirements.txt &&\
  mkdir -p /home/developer/coding/mocrin/ && \
  cd /home/developer/coding/ && \
  git clone https://github.com/tesseract-ocr/tesseract && \
  cd tesseract &&\ 
  ./autogen.sh &&\
  ./configure && \
  make && \
  make install && \
  ldconfig &&\
  wget https://raw.github.com/tesseract-ocr/tessdata/master/eng.traineddata && \
  mv eng.traineddata /usr/local/share/tessdata/ && \
  chmod -R 777 /usr/local/share/tessdata/ && \
  cd .. && \
  git clone https://github.com/sirfz/tesserocr && \
  cd tesserocr && \
  python3 setup.py install  && \
  cd .. && \
  git clone https://github.com/JKamlah/ocropy && \
  cd ocropy &&\
  git checkout extended-hocr && \
  apt-get install -y $(cat PACKAGES) && \
  wget -nd http://www.tmbdev.net/en-default.pyrnn.gz && \
  mv en-default.pyrnn.gz models/ && \
  python ./setup.py install && \
  apt-get clean

WORKDIR /home/developer/coding/mocrin/
