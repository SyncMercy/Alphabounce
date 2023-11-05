FROM nodejs

RUN mkdir /root/alphabounce/
RUN mkdir /var/log/alphabounce/
RUN bash -c '. /root/.nvm/nvm.sh'
ADD ./configs/*.conf /etc/supervisor/conf.d/
ADD ./v2/api-bin/package.json /root/alphabounce/
ADD ./v2/api-bin/package-lock.json /root/alphabounce/
RUN bash -c '. /root/.nvm/nvm.sh && cd /root/alphabounce/ && npm i'

EXPOSE 3000
COPY ./v2/api-bin/ /root/alphabounce/
COPY ./v2/bin/ /root/alphabounce/bin/
