# Data-only bounded transport inspection. Does not execute archived programs or invoke Git.
require 'json'
require 'digest'
require 'zlib'
require 'stringio'
require 'rubygems/package'

root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-appendix-export-execution-20260912-v1'
archive=File.join(root,'export-envelope.tar.gz')
destination=File.join(root,'received-output-v1')
raise 'receiving directory already exists' if File.exist?(destination)||File.symlink?(destination)
raw=File.binread(archive)
raise 'unbound transport' unless raw.bytesize==28147550 && Digest::SHA256.hexdigest(raw)=='332dc07aaada3d2884c271fec28f69383642434414f1074ffc10225a9d268cfa'
gz=Zlib::GzipReader.new(StringIO.new(raw))
expanded=gz.read((256<<20)+1)
raise 'expanded transport exceeds bound' if expanded.bytesize>(256<<20)
raise 'multiple or trailing gzip streams' unless gz.unused.to_s.empty?
gz.close
stream=StringIO.new(expanded)
entries=[]; seen={}; total=0
Gem::Package::TarReader.new(stream) do |tar|
  tar.each do |entry|
    raise 'too many archive members' if entries.size>=12000
    header=expanded.byteslice(stream.pos-512,512)
    raise 'non-USTAR framing' unless header.byteslice(257,6)=="ustar\0" && header.byteslice(263,2)=='00'
    octal=header.byteslice(148,8).delete("\0 ")
    raise 'invalid tar checksum syntax' unless octal.match?(/\A[0-7]+\z/)
    checksum=header.bytes.each_with_index.sum{|byte,i|i>=148&&i<156 ? 32 : byte}
    raise 'tar header checksum mismatch' unless checksum==octal.to_i(8)
    kind=entry.header.typeflag
    raise 'links or special records refused' unless kind=='0'||kind=='5'
    raise 'unexpected archive owner' unless entry.header.uid==0 && entry.header.gid==0
    name=entry.full_name
    raise 'unsafe archive path bytes' unless name.match?(/\A[a-zA-Z0-9._\/-]+\z/)
    name=name.chomp('/') if kind=='5'
    parts=name.split('/',-1)
    raise 'unsafe archive path components' if parts.any?{|p|p.empty?||p=='.'||p=='..'}
    allowed=(name=='repository.git'&&kind=='5')||name.start_with?('repository.git/')||(['manifest.json','COMPLETE'].include?(name)&&kind=='0')
    raise 'archive member outside output allowlist' unless allowed
    raise 'duplicate or case-colliding member' if seen[name.downcase]
    seen[name.downcase]=true
    size=entry.header.size
    raise 'member outside size bound' unless size>=0 && size<=(16<<20)
    raise 'directory contains payload' if kind=='5'&&size!=0
    total+=size;raise 'member sum exceeds bound' if total>(128<<20)
    body=size.zero? ? ''.b : entry.read
    raise 'member truncated' unless body.bytesize==size
    entries<<{'path'=>name,'kind'=>kind,'bytes'=>size,'sha256'=>Digest::SHA256.hexdigest(body),'body'=>body}
  end
end
tail=expanded.byteslice(stream.pos,expanded.bytesize-stream.pos)
raise 'unparsed archive suffix' unless tail.delete("\0").empty?
raise 'missing archive terminator' unless expanded.bytesize>=1024 && expanded.byteslice(-1024,1024)==("\0"*1024)
by_path={};entries.each{|entry|by_path[entry.fetch('path')]=entry}
raise 'repository root absent' unless by_path.fetch('repository.git').fetch('kind')=='5'
manifest=by_path.fetch('manifest.json').fetch('body')
raise 'manifest differs from reviewed plan' unless manifest.bytesize==1639381 && Digest::SHA256.hexdigest(manifest)=='838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152'
raise 'completion marker differs' unless by_path.fetch('COMPLETE').fetch('body')=="838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152\n"
entries.each do |entry|
  parent=File.dirname(entry.fetch('path'))
  raise 'archive parent missing or not a directory' unless parent=='.'||by_path.fetch(parent).fetch('kind')=='5'
end
# All framing, member names, types, bounds and required result bytes have passed.
# Create only new private data files; do not retain executable mode bits.
Dir.mkdir(destination,0700)
entries.select{|e|e.fetch('kind')=='5'}.sort_by{|e|e.fetch('path').split('/').size}.each do |entry|
  Dir.mkdir(File.join(destination,entry.fetch('path')),0700)
end
entries.select{|e|e.fetch('kind')=='0'}.each do |entry|
  out=File.join(destination,entry.fetch('path'))
  File.open(out,File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(entry.fetch('body'))}
  raise 'received file differs' unless Digest::SHA256.file(out).hexdigest==entry.fetch('sha256')
end
index={'schema'=>'zeo.archive-appendix-received-envelope/v1','transport_sha256'=>Digest::SHA256.hexdigest(raw),'transport_bytes'=>raw.bytesize,'expanded_bytes'=>expanded.bytesize,'member_bytes'=>total,'members'=>entries.map{|e|e.reject{|k,_|k=='body'}},'scope'=>'Only repository.git descendants, manifest.json and COMPLETE; all files inert; independent Git object verification pending.'}
index_path=File.join(root,'received-member-index-v1.json')
File.open(index_path,File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(index)+"\n")}
puts JSON.generate({destination:destination,members:entries.size,files:entries.count{|e|e.fetch('kind')=='0'},expanded_bytes:expanded.bytesize,member_bytes:total,index_sha256:Digest::SHA256.file(index_path).hexdigest,manifest_sha256:Digest::SHA256.hexdigest(manifest)})
