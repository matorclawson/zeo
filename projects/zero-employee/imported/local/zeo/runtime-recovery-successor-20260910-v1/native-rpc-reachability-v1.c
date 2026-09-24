#include <sys/socket.h>
#include <sys/vsock.h>
#include <sys/ioctl.h>
#include <unistd.h>
#include <stdint.h>
#include <stdio.h>
#include <errno.h>
#include <fcntl.h>
#include <poll.h>
int main(void) {
 if (getuid()!=502) return 91;
 int s=socket(AF_VSOCK,SOCK_STREAM,0); if(s<0){printf("socket_errno=%d\n",errno);return 92;}
 uint32_t local=0; if(ioctl(s,IOCTL_VM_SOCKETS_GET_LOCAL_CID,&local)<0){printf("local_cid_errno=%d\n",errno);close(s);return 93;} close(s);
 printf("uid=%u local_cid=%u\n",getuid(),local);
 uint32_t ids[]={0,1,2,local};int reachable=0;
 for(int i=0;i<4;i++){
  s=socket(AF_VSOCK,SOCK_STREAM,0);if(s<0)return 94;
  fcntl(s,F_SETFL,O_NONBLOCK);
  struct sockaddr_vm a={0};a.svm_len=sizeof(a);a.svm_family=AF_VSOCK;a.svm_port=8080;a.svm_cid=ids[i];
  int rc=connect(s,(struct sockaddr*)&a,sizeof(a));int e=errno;
  if(rc<0 && e==EINPROGRESS){struct pollfd p={.fd=s,.events=POLLOUT};int v=poll(&p,1,1000);if(v>0){socklen_t len=sizeof(e);if(getsockopt(s,SOL_SOCKET,SO_ERROR,&e,&len)<0)e=errno;rc=e? -1:0;}else{e=ETIMEDOUT;}}
  printf("cid=%u port=8080 connected=%d errno=%d\n",ids[i],rc==0,rc==0?0:e);if(rc==0)reachable++;close(s);
 }
 return reachable?10:0;
}
