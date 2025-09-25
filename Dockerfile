FROM node:lts-buster
RUN git clone https://github.com/MSELA-CHUI-XMD/MSELA-CHUI-XMD.git
WORKDIR /root/MSELA-CHUI-XMD 
RUN npm install && npm install -g pm2 || yarn install --network-concurrency 1
COPY . .
EXPOSE 9090
CMD ["npm", "start"]

