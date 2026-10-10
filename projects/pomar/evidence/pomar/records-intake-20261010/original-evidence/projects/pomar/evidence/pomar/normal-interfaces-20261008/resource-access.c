#include <libproc.h>
#include <sys/proc_info.h>
#include <errno.h>
#include <stdio.h>
#include <unistd.h>
int main(void) {
 int pids[]={10086,12878,33983,59144,90200};
 printf("observer_uid=%u\n",getuid());
 for (unsigned i=0;i<sizeof(pids)/sizeof(pids[0]);i++) {
  int pid=pids[i];struct proc_bsdshortinfo shortinfo={0}; errno=0; int shortbytes=proc_pidinfo(pid,PROC_PIDT_SHORTBSDINFO,0,&shortinfo,sizeof(shortinfo)); int shorterr=errno;struct proc_bsdinfo before={0},after={0};char path[4096];
  errno=0;int identity=proc_pidinfo(pid,PROC_PIDTBSDINFO,0,&before,sizeof(before));int identity_errno=errno;
  errno=0;int exe=proc_pidpath(pid,path,sizeof(path));int exe_errno=errno;
  errno=0;int fds=proc_pidinfo(pid,PROC_PIDLISTFDS,0,NULL,0);int fds_errno=errno;
  errno=0;int ports=proc_pidinfo(pid,PROC_PIDLISTFILEPORTS,0,NULL,0);int ports_errno=errno;
  struct proc_regionwithpathinfo region={0};errno=0;
  int mapping=proc_pidinfo(pid,PROC_PIDREGIONPATHINFO,0,&region,sizeof(region));int mapping_errno=errno;
  int stable=proc_pidinfo(pid,PROC_PIDTBSDINFO,0,&after,sizeof(after))==sizeof(after) && identity==sizeof(before) && before.pbi_pid==after.pbi_pid && before.pbi_uid==after.pbi_uid && before.pbi_start_tvsec==after.pbi_start_tvsec && before.pbi_start_tvusec==after.pbi_start_tvusec;
  printf("pid=%d short_bytes=%d short_errno=%d uid=%u birth=%llu.%llu identity_bytes=%d identity_errno=%d stable=%d executable_bytes=%d executable_errno=%d fd_inventory_bytes=%d fd_errno=%d fileport_inventory_bytes=%d fileport_errno=%d first_mapping_bytes=%d mapping_errno=%d\n",pid,shortbytes,shorterr,shortinfo.pbsi_uid,before.pbi_start_tvsec,before.pbi_start_tvusec,identity,identity_errno,stable,exe,exe_errno,fds,fds_errno,ports,ports_errno,mapping,mapping_errno);
 }
 return 0;
}
