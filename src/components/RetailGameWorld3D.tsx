import { useEffect, useRef } from "react";
import * as THREE from "three";

type Props={storeName:string;day:number;customers:number;stock:number;onZone:(zone:string)=>void};
export default function RetailGameWorld3D({storeName,day,customers,stock,onZone}:Props){
 const host=useRef<HTMLDivElement>(null);
 useEffect(()=>{
  const el=host.current;if(!el)return;
  const scene=new THREE.Scene();scene.background=new THREE.Color("#101b35");scene.fog=new THREE.Fog("#101b35",18,42);
  const camera=new THREE.PerspectiveCamera(42,1,.1,100);camera.position.set(10,9,13);
  const renderer=new THREE.WebGLRenderer({antialias:true,alpha:false});renderer.setPixelRatio(Math.min(window.devicePixelRatio,2));renderer.shadowMap.enabled=true;renderer.shadowMap.type=THREE.PCFSoftShadowMap;renderer.outputColorSpace=THREE.SRGBColorSpace;renderer.toneMapping=THREE.ACESFilmicToneMapping;renderer.toneMappingExposure=1.25;el.appendChild(renderer.domElement);
  scene.add(new THREE.HemisphereLight(0xddeeff,0x26334e,2));
  const sun=new THREE.DirectionalLight(0xffffff,3);sun.position.set(7,12,8);sun.castShadow=true;sun.shadow.mapSize.set(2048,2048);scene.add(sun);
  const root=new THREE.Group();scene.add(root);
  const mat=(color:string,roughness=.75,metalness=0)=>new THREE.MeshStandardMaterial({color,roughness,metalness});
  const floor= new THREE.Mesh(new THREE.BoxGeometry(16,.35,12),mat("#b8c9df"));floor.position.y=-.2;floor.receiveShadow=true;root.add(floor);
  const wallMat=mat("#dbeafe"),trim=mat("#24344f"),wood=mat("#a66a36"),shelf=mat("#344c68"),neon=mat("#4de7f5",.3,.3);
  const wall=(w:number,h:number,d:number,x:number,y:number,z:number,m:THREE.Material)=>{const o=new THREE.Mesh(new THREE.BoxGeometry(w,h,d),m);o.position.set(x,y,z);o.castShadow=true;o.receiveShadow=true;root.add(o);return o};
  wall(16,4,.25,0,2,-6,wallMat);wall(.25,4,12,-8,2,0,wallMat);wall(.25,4,12,8,2,0,wallMat);
  wall(15,.12,.3,0,4.08,-5.8,trim);wall(.12,4,11.5,-7.8,2,0,trim);
  const sign=wall(5,.55,.18,0,3.35,-5.78,trim);
  const addText=(text:string,x:number,y:number,z:number,color="#66efff")=>{const canvas=document.createElement("canvas");canvas.width=512;canvas.height=96;const ctx=canvas.getContext("2d")!;ctx.clearRect(0,0,512,96);ctx.fillStyle=color;ctx.font="bold 48px Arial";ctx.textAlign="center";ctx.fillText(text.slice(0,22).toUpperCase(),256,65);const tex=new THREE.CanvasTexture(canvas);tex.colorSpace=THREE.SRGBColorSpace;const mesh=new THREE.Mesh(new THREE.PlaneGeometry(4.7,.55),new THREE.MeshBasicMaterial({map:tex,transparent:true}));mesh.position.set(x,y,z);root.add(mesh);};
  addText(storeName,0,3.35,-5.66);
  // shelving aisles with colorful merchandise blocks
  for(let row=0;row<3;row++){const z=-3.8+row*2.2;for(let col=0;col<2;col++){const x=-5.5+col*3.5;wall(2.6,1.8,.75,x,.95,z,shelf);for(let level=0;level<3;level++){wall(2.55,.08,.82,x,.35+level*.58,z,trim);for(let k=0;k<5;k++){const colors=["#ffca58","#fb7185","#43c6e8","#9b8af5","#50d6a0"];const box=new THREE.Mesh(new THREE.BoxGeometry(.32,.34,.36),mat(colors[(k+level+row)%5],.4));box.position.set(x-1+k*.5,.57+level*.58,z-.05);box.castShadow=true;root.add(box);}}}}
  // central gondola
  wall(2.7,1.25,.95,0,.68,0,wood);for(let i=0;i<4;i++){const crate=wall(.48,.38,.7,-.9+i*.6,1.48,0,[ "#fbbf24","#fb7185","#38bdf8","#4ade80"].map(c=>mat(c))[i]);crate.rotation.y=.08;}
  // checkout counters and screen
  wall(2.2,1.2,1.1,5,.62,-2,mat("#1d4ed8"));wall(1.3,.65,.12,5,1.65,-2.2,trim);wall(.85,.38,.05,5,1.67,-2.29,neon);
  // entrance frame and floor path
  wall(3,.12,.18,0,.08,5.75,neon);
  const path= new THREE.Mesh(new THREE.PlaneGeometry(3,5),mat("#d5e8ff"));path.rotation.x=-Math.PI/2;path.position.set(0,.0,3.1);root.add(path);
  // decorative lamps
  for(const x of [-5,0,5]){const pole=new THREE.Mesh(new THREE.CylinderGeometry(.06,.08,2.6,10),trim);pole.position.set(x,3.1,-4.8);root.add(pole);const lamp=new THREE.PointLight(0x8beeff,14,6);lamp.position.set(x,3.8,-4.6);root.add(lamp);}
  // animated customers with shopping baskets
  const people:THREE.Group[]=[];const count=Math.max(2,Math.min(12,Math.ceil(customers/8)||3));
  for(let i=0;i<count;i++){const g=new THREE.Group();const shirt=mat(["#2563eb","#e11d48","#059669","#8b5cf6","#ea580c"][i%5]);const skin=mat("#d9a783");const body=new THREE.Mesh(new THREE.CapsuleGeometry(.22,.55,4,8),shirt);body.position.y=.65;g.add(body);const head=new THREE.Mesh(new THREE.SphereGeometry(.2,12,10),skin);head.position.y=1.18;g.add(head);const basket=new THREE.Mesh(new THREE.BoxGeometry(.35,.22,.3),mat("#fbbf24"));basket.position.set(.25,.55,.08);g.add(basket);g.position.set(-5+(i%4)*3.1,.05,1+(Math.floor(i/4))*1.1);root.add(g);people.push(g);}
  // camera orbit controls
  let dragging=false,lastX=0,lastY=0,rotY=-.18,rotX=.0,zoom=1;
  const down=(e:PointerEvent)=>{dragging=true;lastX=e.clientX;lastY=e.clientY;renderer.domElement.setPointerCapture(e.pointerId);};
  const move=(e:PointerEvent)=>{if(!dragging)return;rotY+=(e.clientX-lastX)*.008;rotX=THREE.MathUtils.clamp(rotX+(e.clientY-lastY)*.004,-.3,.55);lastX=e.clientX;lastY=e.clientY;};
  const up=()=>{dragging=false;};const wheel=(e:WheelEvent)=>{e.preventDefault();zoom=THREE.MathUtils.clamp(zoom+e.deltaY*.001,.72,1.45);};
  renderer.domElement.addEventListener("pointerdown",down);renderer.domElement.addEventListener("pointermove",move);renderer.domElement.addEventListener("pointerup",up);renderer.domElement.addEventListener("pointercancel",up);renderer.domElement.addEventListener("wheel",wheel,{passive:false});
  const resize=()=>{const w=el.clientWidth,h=Math.max(280,Math.min(440,el.clientWidth*.62));renderer.setSize(w,h,false);camera.aspect=w/h;camera.updateProjectionMatrix();};const observer=new ResizeObserver(resize);observer.observe(el);resize();
  let frame=0;let alive=true;const animate=()=>{if(!alive)return;frame++;root.rotation.y=rotY;root.rotation.x=rotX;camera.position.set(10*zoom,9*zoom,13*zoom);camera.lookAt(0,1,0);people.forEach((p,i)=>{p.position.x=-5+(i%4)*3.1+Math.sin(frame*.018+i)*.45;p.position.z=1+Math.floor(i/4)*1.1+Math.cos(frame*.014+i)*.3;p.rotation.y=Math.sin(frame*.02+i)*.35;});renderer.render(scene,camera);requestAnimationFrame(animate);};const raf=requestAnimationFrame(animate);
  return()=>{alive=false;cancelAnimationFrame(raf);observer.disconnect();renderer.domElement.removeEventListener("pointerdown",down);renderer.domElement.removeEventListener("pointermove",move);renderer.domElement.removeEventListener("pointerup",up);renderer.domElement.removeEventListener("pointercancel",up);renderer.domElement.removeEventListener("wheel",wheel);renderer.dispose();scene.traverse(o=>{if(o instanceof THREE.Mesh){o.geometry.dispose();const m=o.material;if(Array.isArray(m))m.forEach(v=>v.dispose());else m.dispose();}});el.removeChild(renderer.domElement);};
 },[storeName,customers]);
 return <div className="overflow-hidden rounded-xl border border-cyan-900/60 bg-[#101b35]">
  <div className="flex items-center justify-between px-3 py-2 text-[10px] font-semibold text-cyan-100"><span>WORLD 3D · DRAG UNTUK PUTAR · SCROLL UNTUK ZOOM</span><span>HARI {day} · {stock} STOK</span></div>
  <div ref={host} className="w-full touch-pan-y" />
  <div className="grid grid-cols-3 gap-2 p-3 pt-1">{["Rak & persediaan","Kasir & penjualan","Promosi toko"].map((z,i)=><button key={z} onClick={()=>onZone(z)} className="rounded-lg bg-white/10 px-2 py-2 text-[10px] font-semibold text-white hover:bg-cyan-900/60">{["🛒 Rak","💳 Kasir","🎯 Promo"][i]}</button>)}</div>
 </div>;
}
