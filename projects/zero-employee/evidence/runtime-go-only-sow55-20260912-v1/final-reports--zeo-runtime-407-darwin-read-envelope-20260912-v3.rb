# Data-only receiving adaptation of the fully read and previously executed
# /tmp/zeo-org-support-read-export-envelope-20260912-v1.rb.
# Same USTAR/header/checksum/type/bounds/terminator checks; narrowed to nine
# literal regular members, raw uncompressed transport, and407 artifact bindings.
# No candidate program, Git, shell archive extractor, or signing is invoked.
require 'json'
require 'digest'
require 'stringio'
require 'rubygems/package'

raise 'exact independently observed transport SHA256 argument required' unless ARGV.size==1 && ARGV[0].match?(/\A[0-9a-f]{64}\z/)
root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-darwin-receiving-20260912-v1'
archive=root+'/transport.tar'
destination=root+'/received-input-v1'
source='407d7a757454fee1c608723a26c8783a1247620d'
request='6c7628568f49b02192b4d1eb4c7045ffa05b5d625ac927efe2e53f619cac728a'
expected={
  'zeo'=>'0fb62817cb60b1e66438d888ff75370959df6ef369c5c428e5766ced590a7354',
  'zeo-bootstrap'=>'a9333de30c1cfb4b696e49b674151ed18e2054fd07ab2dd1fbbbe171fb57cd56',
  'zeo-cutover'=>'dc7e184ddc393fb72b3ed922679fb764d388b76d71dcc91371f05595f946e1bd'
}
allowed=expected.keys+expected.keys.map{|n|'build-metadata/'+n+'.txt'}+['build-manifest.json','producer-binding.json','SHA256SUMS.txt']
walk=root
loop do
  st=File.lstat(walk)
  raise 'unsafe receiving ancestry' unless st.directory? && !st.symlink? && [0,Process.uid].include?(st.uid) && (st.mode&0022)==0
  break if walk=='/'
  walk=File.dirname(walk)
end
root_stat=File.lstat(root)
raise 'receiving root must be privately owned' unless root_stat.uid==Process.uid && (root_stat.mode&0777)==0700
raise 'receiving output already exists' if File.exist?(destination)||File.symlink?(destination)
flags=File::RDONLY|File::NOFOLLOW|File::NONBLOCK
raw=File.open(archive,flags) do |f|
  st=f.stat
  raise 'unsafe transport custody' unless st.file? && st.uid==Process.uid && (st.mode&0777)==0600 && st.size>0 && st.size<=100000000
  b=f.read(100000001)
  after=f.stat
  raise 'transport changed while read' unless [st.dev,st.ino,st.size,st.mtime,st.ctime]==[after.dev,after.ino,after.size,after.mtime,after.ctime] && b.bytesize==st.size
  b
end
raise 'unbound transport' unless Digest::SHA256.hexdigest(raw)==ARGV[0]
stream=StringIO.new(raw)
entries=[];seen={};total=0
Gem::Package::TarReader.new(stream) do |tar|
  tar.each do |entry|
    raise 'too many members' if entries.size>=9
    header=raw.byteslice(stream.pos-512,512)
    raise 'non-USTAR framing' unless header.byteslice(257,6)=="ustar\0" && header.byteslice(263,2)=='00'
    octal=header.byteslice(148,8).delete("\0 ")
    raise 'invalid checksum syntax' unless octal.match?(/\A[0-7]+\z/)
    checksum=header.bytes.each_with_index.sum{|byte,i|i>=148&&i<156 ? 32 : byte}
    raise 'header checksum mismatch' unless checksum==octal.to_i(8)
    raise 'nonregular member refused' unless entry.header.typeflag=='0'
    raise 'unexpected archive owner or mode' unless entry.header.uid==0 && entry.header.gid==0 && entry.header.mode==0600
    name=entry.full_name
    raise 'member outside literal allowlist' unless allowed.include?(name)
    raise 'duplicate member' if seen[name]
    seen[name]=true
    size=entry.header.size
    bound=expected.key?(name) ? 40000000 : 1000000
    raise 'member size bound' unless size>0 && size<=bound
    total+=size;raise 'total member bound' if total>100000000
    body=entry.read
    raise 'truncated member' unless body.bytesize==size
    padding=(512-size%512)%512
    raise 'nonzero or truncated member padding' unless raw.byteslice(stream.pos,padding)==("    raise 'truncated member' unless body.bytesize==size
    entries<<"*padding)
    entries<<{'path'=>name,'bytes'=>size,'sha256'=>Digest::SHA256.hexdigest(body),'body'=>body}
  end
end
tail=raw.byteslice(stream.pos,raw.bytesize-stream.pos)
raise 'unparsed archive suffix' unless tail.delete("\0").empty?
raise 'missing archive terminator' unless raw.bytesize>=1024 && raw.byteslice(-1024,1024)==("\0"*1024)
raise 'incomplete member set' unless seen.keys.sort==allowed.sort
by_path=entries.to_h{|e|[e.fetch('path'),e]}
expected.each{|name,sha|raise 'qualified binary changed' unless by_path.fetch(name).fetch('sha256')==sha}
sums={}
by_path.fetch('SHA256SUMS.txt').fetch('body').lines.each do |line|
  m=/\A([a-f0-9]{64})  ([A-Za-z0-9.\/-]+)\n\z/.match(line)
  raise 'invalid or duplicate sums row' unless m && !sums.key?(m[2])
  sums[m[2]]=m[1]
end
raise 'wrong sums inventory' unless sums.keys.sort==(allowed-['SHA256SUMS.txt']).sort
sums.each{|name,sha|raise 'sum mismatch' unless by_path.fetch(name).fetch('sha256')==sha}
# Exact decoded shapes reject extra fields. JSON.parse is not a duplicate-key
# detector: the independently pinned complete transport binds the original jq
# output bytes; do not claim this comparison independently detects duplicate keys.
manifest=JSON.parse(by_path.fetch('build-manifest.json').fetch('body'))
artifacts=expected.map{|name,sha|{name:name,binary_sha256:sha,source_commit:source,goos:'darwin',goarch:'arm64',build_metadata:'build-metadata/'+name+'.txt',build_metadata_sha256:by_path.fetch('build-metadata/'+name+'.txt').fetch('sha256')}}
want={schema_version:1,distribution:'runtime',primary_name:'zeo',source_commit:source,binary_sha256:expected.fetch('zeo'),version:'0.13.0',goos:'darwin',goarch:'arm64',build_metadata:'build-metadata/zeo.txt',build_metadata_sha256:artifacts[0].fetch(:build_metadata_sha256),companions:artifacts.drop(1),aliases:[]}
raise 'manifest identity or inventory mismatch' unless manifest==JSON.parse(JSON.generate(want))
expected.each_key do |name|
  metadata=by_path.fetch('build-metadata/'+name+'.txt').fetch('body')
  raise 'metadata toolchain mismatch' unless metadata.lines.first.to_s.end_with?(": go1.27.0\n")
  rows=metadata.lines.drop(1).map{|line|line.strip.split("\t",2)}
  raise 'metadata command mismatch' unless rows.count{|a|a==['path','github.com/zeroemployeeorg/zero-employee/cmd/'+name]}==1
  ['vcs.revision='+source,'vcs.modified=false','GOOS=darwin','GOARCH=arm64','CGO_ENABLED=0','-trimpath=true'].each{|v|raise 'metadata build mismatch' unless rows.count{|a|a==['build',v]}==1}
  raise 'not thin arm64 Mach-O' unless by_path.fetch(name).fetch('body').byteslice(0,8)==[0xfeedfacf,0x0100000c].pack('V2')
end
binding=JSON.parse(by_path.fetch('producer-binding.json').fetch('body'))
want_binding={schema:'zeo.migration-signing-input-provenance/v1',scope:'standalone runtime pin candidate, not full distribution',source_commit:source,qualification_request:request,qualification_log_sha256:'2f0c04ca78ed90dd8853f830c3b426771f3a88f3fd643cffbebe6205096bf1a0',qualification_receipt_file_sha256:'c3b5c76daa4674ab67dc059d7e62fd4b65c4b02103ad506fe0d0d73a0da0295a',version_source:'cmd/zeo/migrated.go productVersion default; v27 build has no ldflags override',candidate_execution:false,build_performed:false}
raise 'producer binding mismatch' unless binding==JSON.parse(JSON.generate(want_binding))
check_root=File.lstat(root)
raise 'receiving root changed' unless [root_stat.dev,root_stat.ino,root_stat.uid,root_stat.mode]==[check_root.dev,check_root.ino,check_root.uid,check_root.mode]
Dir.mkdir(destination,0700)
Dir.mkdir(destination+'/build-metadata',0700)
owned_dirs=[root,destination,destination+'/build-metadata'].to_h{|p|[p,File.lstat(p)]}
check_owned_dirs=lambda do
  owned_dirs.each do |path,original|
    current=File.lstat(path)
    raise 'owned output directory changed' unless current.directory? && !current.symlink? && current.uid==Process.uid && (current.mode&0777)==0700 && [original.dev,original.ino]==[current.dev,current.ino]
  end
end
entries.each do |entry|
  check_owned_dirs.call
  output=destination+'/'+entry.fetch('path')
  File.open(output,File::RDWR|File::CREAT|File::EXCL|File::NOFOLLOW,0600) do |f|
    f.write(entry.fetch('body'));f.flush;f.fsync;f.rewind
    raise 'received bytes changed' unless Digest::SHA256.hexdigest(f.read)==entry.fetch('sha256')
    raise 'received file custody mismatch' unless f.stat.file? && f.stat.uid==Process.uid && (f.stat.mode&0777)==0600
    linked=File.lstat(output)
    raise 'output path no longer names written file' unless linked.file? && !linked.symlink? && [linked.dev,linked.ino]==[f.stat.dev,f.stat.ino]
    check_owned_dirs.call
  end
end
check_owned_dirs.call
index={schema:'zeo.migration-runtime-received-envelope/v1',source:source,request:request,transport_sha256:ARGV[0],transport_bytes:raw.bytesize,members:entries.map{|e|e.reject{|k,_|k=='body'}},scope:'Data-only exact v27 executable hashes plus independently checked thin Mach-O header and metadata sidecars. Embedded Go identity was inspected in qualified guest, not inferred from sidecars as an independent host buildinfo proof.',candidate_executed:false,installed:false}
index_path=root+'/received-member-index-v1.json'
File.open(index_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600){|f|f.write(JSON.pretty_generate(index)+"\n");f.flush;f.fsync}
puts JSON.generate(destination:destination,members:entries.size,index_sha256:Digest::SHA256.file(index_path).hexdigest,manifest_sha256:by_path.fetch('build-manifest.json').fetch('sha256'))
