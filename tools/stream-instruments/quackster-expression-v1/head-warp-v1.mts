// PROVES: Bounded sleeve-only cloth expansion fixes shoulder pivots and hands.
// PAID-FAILURE: Torso widening ballooned the body while leaving the requested sleeves unchanged.
// proven-at: pending motion comparison
const smooth=(a:number,b:number,x:number)=>{const t=Math.max(0,Math.min(1,(x-a)/(b-a)));return t*t*(3-2*t);};
const bump=(a:number,b:number,c:number,x:number)=>smooth(a,b,x)*(1-smooth(b,c,x));
let angle=0;
export function setHeadAngle(value:number){angle=value;}
export function garmentPoint(x:number,y:number):number[]{const w=1-smooth(380,480,y),r=angle*Math.PI/180*w,c=Math.cos(r),s=Math.sin(r);return[600+(x-600)*c-(y-443)*s,443+(x-600)*s+(y-443)*c];}
const mix=(a:number[],b:number[])=>a.map((v,i)=>(v+b[i])/2),fmt=(p:number[])=>p.map(v=>Number(v.toFixed(5))).join(' ');
// Split long curves before mapping control points; unaffected segments retain exact geometry.
export function garmentPath(d:string,scale=1):string{const ts=d.match(/[A-Za-z]|[-+]?(?:\d*\.\d+|\d+\.?\d*)(?:[eE][-+]?\d+)?/g)??[];let i=0,at=[0,0],start=[0,0],out:string[]=[];const point=()=>[Number(ts[i++]),Number(ts[i++])],warp=(p:number[])=>garmentPoint(p[0]*scale,p[1]*scale).map(v=>v/scale);const affected=(pts:number[][])=>{const xs=pts.map(p=>p[0]*scale),ys=pts.map(p=>p[1]*scale);return Math.max(...ys)>380&&Math.min(...ys)<480;};
function line(a:number[],b:number[],depth=0){if(affected([a,b])&&Math.hypot(b[0]-a[0],b[1]-a[1])*scale>12&&depth<10){const m=mix(a,b);line(a,m,depth+1);line(m,b,depth+1);}else out.push('L '+fmt(warp(b)));}
function cubic(a:number[],b:number[],c:number[],d:number[],depth=0){if(affected([a,b,c,d])&&Math.max(Math.hypot(b[0]-a[0],b[1]-a[1]),Math.hypot(c[0]-b[0],c[1]-b[1]),Math.hypot(d[0]-c[0],d[1]-c[1]))*scale>12&&depth<10){const ab=mix(a,b),bc=mix(b,c),cd=mix(c,d),abc=mix(ab,bc),bcd=mix(bc,cd),m=mix(abc,bcd);cubic(a,ab,abc,m,depth+1);cubic(m,bcd,cd,d,depth+1);}else out.push('C '+[b,c,d].map(p=>fmt(warp(p))).join(' '));}
while(i<ts.length){const cmd=ts[i++];if(cmd==='M'){at=point();start=at;out.push('M '+fmt(warp(at)));}else if(cmd==='L'){const b=point();line(at,b);at=b;}else if(cmd==='H'||cmd==='V'){const b=at.slice();b[cmd==='H'?0:1]=Number(ts[i++]);line(at,b);at=b;}else if(cmd==='C'){const b=point(),c=point(),e=point();cubic(at,b,c,e);at=e;}else if(cmd==='Q'){const b=point(),e=point(),c1=at.map((v,j)=>v+(b[j]-v)*2/3),c2=e.map((v,j)=>v+(b[j]-v)*2/3);cubic(at,c1,c2,e);at=e;}else if(cmd==='Z'||cmd==='z'){line(at,start);out.push('Z');at=start;}else throw Error('Unsupported authored path command '+cmd);}
return out.join(' ');}
export function garmentTree(tree:any,scale=1):any{const copy=structuredClone(tree);function visit(node:any){for(const k of Object.keys(node.attrs??{})){if(k==='id')node.attrs[k]=node.attrs[k].replace(/^master-/,'gown-');else if(typeof node.attrs[k]==='string')node.attrs[k]=node.attrs[k].replaceAll('#master-','#gown-');}if(node.tag==='path')node.attrs.d=garmentPath(node.attrs.d,scale);for(const c of node.children??[])visit(c);}visit(copy);return copy;}
