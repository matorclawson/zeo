# Data-only fullfdd archive receiver, adapted from retained407 USTAR receiver v4.
# PREPARED ONLY: no candidate invocation, chmod, signing or install.
require 'json'
require 'digest'
require 'stringio'
require 'zlib'
require 'rubygems/package'
File.umask(0077)
raise 'no arguments' unless ARGV.empty?
DOC_HASHES={"LICENSE"=>"40df7f2d1641818dd76f0fce149a7f25bddf811aefc54ca176e3428be07383af", "README.md"=>"770e2a304c53b5afbe4673091047da7442958965477c447ab14564307a698ed7", "DISTRIBUTION.md"=>"eb501ef1e319a5082199f1806257075d197b5af8c46bf8138497d5a2cdbcef40"}
class UniqueJSON < Hash
 def []=(k,v);raise 'duplicate JSON key' if key?(k);super;end
end
def parse(bytes);JSON.parse(bytes,object_class:UniqueJSON,max_nesting:64);end
def stamp(s);[s.dev,s.ino,s.uid,s.mode,s.size,s.mtime,s.ctime];end
plan_path='/tmp/zeo-runtime-fdd-darwin-receiving-preparation-20260912-v1.json'
raise 'plan pin' unless Digest::SHA256.file(plan_path).hexdigest=='58eb0e8939483dbb563d5b1f8cb913cfb93090fdbad7c5ace9968f5439ec1fa8'
p=parse(File.binread(plan_path));root=p['transfer']['destination_root'];destination=root+'/received-input-v1';archive=root+'/'+p['transfer']['archive_filename']
walk=root
loop do
 st=File.lstat(walk);raise 'unsafe receiving ancestry' unless st.directory? && !st.symlink? && [0,Process.uid].include?(st.uid) && (st.mode&0022)==0
 break if walk=='/'
 walk=File.dirname(walk)
end
root_stat=File.lstat(root);raise 'private receiving owner/mode' unless root_stat.uid==Process.uid && (root_stat.mode&0777)==0700
raise 'existing destination' if File.exist?(destination)||File.symlink?(destination)
raw=File.open(archive,File::RDONLY|File::NOFOLLOW|File::NONBLOCK) do |f|
 before=f.stat;raise 'archive custody/size' unless before.file? && before.uid==Process.uid && (before.mode&0777)==0600 && before.size==56474903
 b=f.read(60000001);linked=File.lstat(archive);raise 'archive changed' unless b.bytesize==before.size && stamp(before)==stamp(f.stat) && !linked.symlink? && [linked.dev,linked.ino]==[before.dev,before.ino]
 b
end
raise 'archive digest' unless Digest::SHA256.hexdigest(raw)==p['guest_archive']['sha256']
compressed=StringIO.new(raw);gz=Zlib::GzipReader.new(compressed);tar_bytes=''.b
begin
 while (chunk=gz.read(1048576)) && !chunk.empty?
  raise 'expanded archive limit' if tar_bytes.bytesize+chunk.bytesize>150000000
  tar_bytes<<chunk
 end
 raise 'concatenated gzip or suffix' unless (gz.unused.nil? || gz.unused.empty?) && compressed.pos==raw.bytesize
ensure
 gz.close
end
stream=StringIO.new(tar_bytes);seen={};entries=[];total=0
bins=p['expected_binaries'].map{|b|b['name']};regular=p['extractor']['allowed_regular'];directories=['./','./build-metadata/']
Gem::Package::TarReader.new(stream) do |tar|
 tar.each do |entry|
  raise 'too many members' if seen.size>=26
  header=tar_bytes.byteslice(stream.pos-512,512)
  magic=header.byteslice(257,8);raise 'unsupported tar framing' unless magic.bytes==[117,115,116,97,114,0,48,48] || magic.bytes==[117,115,116,97,114,32,32,0]
  checksum_text=header.byteslice(148,8).delete("\0 ");raise 'checksum syntax' unless /\A[0-7]+\z/.match?(checksum_text)
  sum=header.bytes.each_with_index.sum{|byte,i|i>=148&&i<156 ? 32 : byte};raise 'tar checksum mismatch' unless sum==checksum_text.to_i(8)
  name=entry.full_name;raise 'duplicate member' if seen[name];seen[name]=true
  h=entry.header;raise 'tar owner' unless h.uid==0 && h.gid==0
  size=h.size;type=h.typeflag
  if directories.include?(name)
   raise 'directory shape' unless type=='5' && size==0 && h.mode==0755
   next
  end
  if name=='./sow-lint'
   raise 'alias shape' unless type=='2' && size==0 && h.mode==0777 && h.linkname=='zeo'
   next
  end
  raise 'unexpected member/type' unless regular.include?(name) && type=='0'
  relative=name.delete_prefix('./');binary=bins.include?(relative)
  raise 'member mode' unless h.mode==(binary ? 0755 : 0644)
  raise 'member size' unless size>0 && size<=(binary ? 40000000 : 1000000)
  total+=size;raise 'total limit' if total>150000000
  body=entry.read;raise 'truncated body' unless body.bytesize==size
  padding=(512-size%512)%512;raise 'padding' unless tar_bytes.byteslice(stream.pos,padding)==0.chr*padding
  entries<<{path:relative,size:size,sha256:Digest::SHA256.hexdigest(body),body:body}
 end
end
expected=regular+directories+['./sow-lint'];raise 'member set' unless seen.keys.sort==expected.sort && entries.size==23
suffix=tar_bytes.byteslice(stream.pos,tar_bytes.bytesize-stream.pos);raise 'unparsed suffix' unless suffix.delete("\0").empty?
raise 'terminator' unless tar_bytes.bytesize>=1024 && tar_bytes.byteslice(-1024,1024)==0.chr*1024
by=entries.to_h{|e|[e[:path],e]};raise 'manifest bytes' unless by.fetch('build-manifest.json')[:sha256]==p['manifest_sha256']
expected_manifest=File.binread(p['manifest_reference']);raise 'reference pin' unless Digest::SHA256.hexdigest(expected_manifest)==p['manifest_sha256']
raise 'manifest shape' unless parse(by.fetch('build-manifest.json')[:body])==parse(expected_manifest)
p['expected_binaries'].each do |b|
 name=b['name'];raise 'binary digest' unless by.fetch(name)[:sha256]==b['binary_sha256']
 metadata=by.fetch(b['build_metadata']);raise 'metadata digest' unless metadata[:sha256]==b['build_metadata_sha256']
 raise 'thin MachO arm64' unless by.fetch(name)[:body].byteslice(0,8)==[0xfeedfacf,0x0100000c].pack('V2')
 text=metadata[:body];raise 'Go version' unless text.lines.first.to_s.end_with?(": go1.27.0\n")
 rows=text.lines.drop(1).map{|line|line.strip.split("\t",2)}
 raise 'module command' unless rows.count{|row|row==['path','github.com/zeroemployeeorg/zero-employee/cmd/'+name]}==1
 ['vcs.revision='+p['source'],'vcs.modified=false','GOOS=darwin','GOARCH=arm64','CGO_ENABLED=0','-trimpath=true'].each{|value|raise 'metadata identity' unless rows.count{|row|row==['build',value]}==1}
end
raise 'build identity differs' unless by.fetch('build-identity.txt')[:body]==by.fetch('build-metadata/zeo.txt')[:body]
DOC_HASHES.each{|name,sha|raise 'source document digest' unless by.fetch(name)[:sha256]==sha}
raise 'root changed' unless stamp(File.lstat(root))==stamp(root_stat)
Dir.mkdir(destination,0700);Dir.mkdir(destination+'/build-metadata',0700)
owned=[root,destination,destination+'/build-metadata'].to_h{|path|[path,File.lstat(path)]}
check=lambda do
 owned.each{|path,b|a=File.lstat(path);raise 'owned directory changed' unless a.directory? && !a.symlink? && a.uid==Process.uid && (a.mode&0777)==0700 && [a.dev,a.ino]==[b.dev,b.ino]}
end
entries.each do |entry|
 check.call;path=destination+'/'+entry[:path]
 File.open(path,File::RDWR|File::CREAT|File::EXCL|File::NOFOLLOW,0600) do |f|
  f.write(entry[:body]);f.flush;f.fsync;f.rewind
  raise 'write mismatch' unless Digest::SHA256.hexdigest(f.read)==entry[:sha256]
  a=File.lstat(path);raise 'write custody' unless a.file? && !a.symlink? && a.uid==Process.uid && (a.mode&0777)==0600 && [a.dev,a.ino]==[f.stat.dev,f.stat.ino]
 end
 check.call
end
check.call;File.symlink('zeo',destination+'/sow-lint');raise 'alias write' unless File.lstat(destination+'/sow-lint').symlink? && File.readlink(destination+'/sow-lint')=='zeo';check.call
index={schema:'zeo.darwin-runtime-receiving/v1',source:p['source'],request:p['request'],archive_sha256:p['guest_archive']['sha256'],archive_bytes:raw.bytesize,expanded_bytes:tar_bytes.bytesize,manifest_sha256:p['manifest_sha256'],members:entries.map{|e|e.reject{|k,_|k==:body}},alias:{name:'sow-lint',target:'zeo'},candidate_executed:false,installed:false,scope:'Host data-only fullarchive verification; embeddedbuildinfo checked by qualifiedLinuxhelper, host checks sidecar and MachOheader only'}
f=root+'/received-member-index-v1.json';File.open(f,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600){|o|o.write(JSON.pretty_generate(index)+"\n");o.flush;o.fsync}
puts JSON.generate(destination:destination,regular_files:entries.size,alias:'sow-lint -> zeo',index_sha256:Digest::SHA256.file(f).hexdigest)
