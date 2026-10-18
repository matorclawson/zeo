import ctypes,os,hashlib,stat
lib=ctypes.CDLL('/usr/lib/libSystem.B.dylib',use_errno=True)
lib.copyfile.argtypes=[ctypes.c_char_p,ctypes.c_char_p,ctypes.c_void_p,ctypes.c_uint32];lib.copyfile.restype=ctypes.c_int
lib.listxattr.argtypes=[ctypes.c_char_p,ctypes.c_void_p,ctypes.c_size_t,ctypes.c_int];lib.listxattr.restype=ctypes.c_ssize_t
lib.getxattr.argtypes=[ctypes.c_char_p,ctypes.c_char_p,ctypes.c_void_p,ctypes.c_size_t,ctypes.c_uint32,ctypes.c_int];lib.getxattr.restype=ctypes.c_ssize_t
lib.acl_get_link_np.argtypes=[ctypes.c_char_p,ctypes.c_int];lib.acl_get_link_np.restype=ctypes.c_void_p
lib.acl_to_text.argtypes=[ctypes.c_void_p,ctypes.POINTER(ctypes.c_ssize_t)];lib.acl_to_text.restype=ctypes.c_void_p
lib.acl_free.argtypes=[ctypes.c_void_p]
def checked(n):
 if n<0:raise OSError(ctypes.get_errno(),os.strerror(ctypes.get_errno()))
 return n
def metadata(p):
 p=os.fsencode(p);n=checked(lib.listxattr(p,None,0,1));b=ctypes.create_string_buffer(n);checked(lib.listxattr(p,b,n,1));x={}
 for name in sorted(q for q in b.raw.split(b'\0') if q):
  n=checked(lib.getxattr(p,name,None,0,0,1));v=ctypes.create_string_buffer(n);checked(lib.getxattr(p,name,v,n,0,1));x[os.fsdecode(name)]=hashlib.sha256(v.raw).hexdigest()
 a=lib.acl_get_link_np(p,0x100)
 if not a:
  if ctypes.get_errno()==2:return {'xattrs':x,'acl_sha256':None}
  raise OSError(ctypes.get_errno(),'acl_get_link_np')
 try:
  size=ctypes.c_ssize_t();t=lib.acl_to_text(a,ctypes.byref(size))
  if not t:raise OSError(ctypes.get_errno(),'acl_to_text')
  try:acl=hashlib.sha256(ctypes.string_at(t,size.value)).hexdigest()
  finally:lib.acl_free(t)
 finally:lib.acl_free(a)
 return {'xattrs':x,'acl_sha256':acl}
def copy_metadata(s,d):
 if stat.S_ISREG(os.lstat(d).st_mode):
  os.chmod(d,stat.S_IMODE(os.lstat(s).st_mode)|0o200)
 if not stat.S_ISFIFO(os.lstat(s).st_mode):
  checked(lib.copyfile(os.fsencode(s),os.fsencode(d),None,7|(1<<18)|(1<<19)))
 st=os.lstat(s)
 if os.lstat(d).st_gid!=st.st_gid:os.chown(d,-1,st.st_gid,follow_symlinks=False)
 os.utime(d,ns=(st.st_atime_ns,st.st_mtime_ns),follow_symlinks=False)
