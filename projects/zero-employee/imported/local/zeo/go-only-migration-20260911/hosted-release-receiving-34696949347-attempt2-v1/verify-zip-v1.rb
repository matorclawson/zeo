require 'json'
require 'digest'
require 'zlib'
require 'open3'
# Inert ZIP data inspection only. Never executes a received file.
zip, metadata, out = ARGV
raise 'arguments' unless ARGV.length == 3
m=JSON.parse(File.binread(metadata)); b=File.binread(zip)
raise 'ZIP size' unless b.bytesize == m.fetch('size_in_bytes') && b.bytesize < 256*1024*1024
sha=Digest::SHA256.hexdigest(b)
raise 'ZIP digest' unless m.fetch('digest') == 'sha256:'+sha
pos=b.rindex("PK\x05\x06".b); raise 'EOCD missing' unless pos
endrec=b.byteslice(pos+4,18).unpack('vvvvVVv')
disk,cdisk,n_disk,n,cdsize,cdoff,comment=endrec
raise 'ZIP bounds' unless disk==0 && cdisk==0 && n_disk==n && n.between?(1,200) && pos+22+comment==b.bytesize && cdoff+cdsize==pos
members=[]; at=cdoff; seen={}
n.times do
 raise 'central signature' unless b.byteslice(at,4)=="PK\x01\x02".b
 v=b.byteslice(at+4,42).unpack('vvvvvvVVVvvvvvVV')
 made,need,flags,method,tm,dt,crc,comp,size,nlen,xlen,clen,start,intattr,extattr,offset=v
 name=b.byteslice(at+46,nlen)
 raise 'member safety' unless name.valid_encoding? && name.match?(/\A[A-Za-z0-9_.\/-]+\z/) && !name.start_with?('/') && !name.split('/').include?('..') && !name.split('/').include?('.') && !seen[name] && start==0 && (flags&1)==0 && [0,8].include?(method) && size<=128*1024*1024
 seen[name]=true; type=(extattr>>16)&0170000
 raise 'member type' unless [0,0100000,0040000].include?(type)
 raise 'local signature' unless b.byteslice(offset,4)=="PK\x03\x04".b
 local=b.byteslice(offset+4,26).unpack('vvvvvVVVvv'); ln,lx=local[-2,2]
 raise 'local name mismatch' unless b.byteslice(offset+30,ln)==name && local[1]==flags && local[2]==method
 body_at=offset+30+ln+lx
 raise 'local bounds' unless body_at+comp<=cdoff
 compressed=b.byteslice(body_at,comp)
 if method==8
  inf=Zlib::Inflate.new(-Zlib::MAX_WBITS); data=inf.inflate(compressed); data << inf.finish; inf.close
 else
  data=compressed
 end
 raise 'member integrity' unless data.bytesize==size && Zlib.crc32(data)==crc
 members << {name:name,size:size,sha256:Digest::SHA256.hexdigest(data),zip_mode:extattr>>16,data:data}
 at+=46+nlen+xlen+clen
end
raise 'central length' unless at==pos
Dir.mkdir(out,0700)
# Only write safe ordinary members under the private destination, never restore ZIP modes.
members.each do |v|
 name=v[:name]
 next if name.end_with?('/')
 components=name.split('/'); here=out
 components[0...-1].each { |c| here=File.join(here,c); Dir.mkdir(here,0700) unless File.directory?(here) }
 File.write(File.join(out,name),v[:data],mode:'wb',perm:0600)
end
report={artifact_id:m.fetch('id'),name:m.fetch('name'),zip_sha256:sha,size:b.bytesize,members:members.map{|v|v.reject{|k,_|k==:data}}}
File.write(out+'.inspection.json',JSON.pretty_generate(report)+"\n",mode:'wb',perm:0600)
puts JSON.generate(report.reject{|k,_|k==:members}.merge(member_count:members.length))
