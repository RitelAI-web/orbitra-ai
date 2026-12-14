import { useEffect, useRef, useState } from "react";
import * as THREE from "three";
import { RoundedBoxGeometry } from "three/addons/geometries/RoundedBoxGeometry.js";

type Props={storeName:string;day:number;customers:number;stock:number;onZone:(zone:string)=>void;onRestock:(quantity:number)=>boolean;onSale:()=>boolean};
export default function RetailGameWorld3D({storeName,day,customers,stock,onZone,onRestock,onSale}:Props){
 const host=useRef<HTMLDivElement>(null);
 const [hint,setHint]=useState("Jelajahi toko, ambil barang, lalu isi rak dan layani pelanggan.");
 const [carried,setCarried]=useState(0); const [shelfUnits,setShelfUnits]=useState(Math.max(0,stock));
 const [served,setServed]=useState(0); const [queueCount,setQueueCount]=useState(0); const queueRef=useRef(0); const serveNextRef=useRef<(()=>boolean)|null>(null); const [outside,setOutside]=useState(false); const [nearbyZone,setNearbyZone]=useState("none");
 const nearbyRef=useRef("none");
 const carriedVisualRef=useRef<THREE.Group|null>(null); const heldCartonRef=useRef<THREE.Mesh|null>(null);
 useEffect(()=>{if(carriedVisualRef.current)carriedVisualRef.current.visible=carried>0;},[carried]);
 const [mission,setMission]=useState("Ambil 3 barang dari area stok.");
 useEffect(()=>{setShelfUnits(Math.max(0,stock));},[stock]);

 const moveInput=useRef({x:0,y:0}); const outsideMode=useRef(false); const outdoorRef=useRef<THREE.Group|null>(null); const playerRef=useRef<THREE.Vector3|null>(null);
 useEffect(()=>{
  const el=host.current;if(!el)return;
  const scene=new THREE.Scene();scene.background=new THREE.Color("#101b35");scene.fog=new THREE.Fog("#101b35",18,42);
  const camera=new THREE.PerspectiveCamera(68,1,.05,120);camera.position.set(0,2.7,8.8);
  const renderer=new THREE.WebGLRenderer({antialias:true,alpha:false});renderer.setPixelRatio(Math.min(window.devicePixelRatio,2));renderer.shadowMap.enabled=true;renderer.shadowMap.type=THREE.PCFSoftShadowMap;renderer.outputColorSpace=THREE.SRGBColorSpace;renderer.toneMapping=THREE.ACESFilmicToneMapping;renderer.toneMappingExposure=1.25;el.appendChild(renderer.domElement);
  scene.add(new THREE.HemisphereLight(0xe5f3ff,0x26334e,2.35));
  const sun=new THREE.DirectionalLight(0xfff2dc,3.2);sun.position.set(7,12,8);sun.castShadow=true;sun.shadow.mapSize.set(2048,2048);scene.add(sun);
  const fillLight=new THREE.DirectionalLight(0x8ccfff,1.05);fillLight.position.set(-8,7,-4);scene.add(fillLight);
  const warmLight=new THREE.PointLight(0xffd6a0,22,18);warmLight.position.set(0,3.5,1);scene.add(warmLight);
  const root=new THREE.Group();scene.add(root);
  const mat=(color:string,roughness=.75,metalness=0)=>new THREE.MeshStandardMaterial({color,roughness,metalness});
  const wallMat=mat("#dbeafe"),trim=mat("#24344f"),wood=mat("#a66a36"),shelf=mat("#344c68"),neon=mat("#4de7f5",.3,.3);
  const outdoor=new THREE.Group();scene.add(outdoor); outdoor.visible=false; outdoorRef.current=outdoor;
  // Walkable exterior: storefront facade, illuminated sign, glass entrance and parking frontage.
  const facadeMat=mat("#e2e8f0"), glassMat=new THREE.MeshStandardMaterial({color:"#7dd3fc",roughness:.16,metalness:.18,transparent:true,opacity:.62});
  const extBox=(w:number,h:number,d:number,x:number,y:number,z:number,m:THREE.Material)=>{const o=new THREE.Mesh(new THREE.BoxGeometry(w,h,d),m);o.position.set(x,y,z);o.castShadow=true;o.receiveShadow=true;outdoor.add(o);return o;};
  extBox(17,5.1,.55,0,2.45,-8.5,facadeMat);
  extBox(17,.42,.72,0,5.12,-8.48,trim);
  extBox(7.2,.72,.16,0,4.5,-8.12,neon);
  extBox(5.8,.5,.05,0,4.5,-8.0,mat("#0f172a"));
  for(const x of [-6.3,-3.2,3.2,6.3]){extBox(2.55,2.65,.08,x,2.25,-8.16,glassMat);extBox(.07,2.8,.12,x,2.25,-8.05,trim);}
  extBox(1.65,2.9,.12,0,1.85,-8.08,mat("#2563eb"));
  extBox(.18,3.15,.22,-.92,1.85,-8.05,trim);extBox(.18,3.15,.22,.92,1.85,-8.05,trim);
  extBox(18,.12,3.4,0,.02,-6.15,mat("#cbd5e1"));
  for(const x of [-5.5,0,5.5]){extBox(2.3,.08,4.4,x,.06,-12.1,mat("#475569"));extBox(.12,.08,.7,x-1,.12,-12.1,mat("#f8fafc"));extBox(.12,.08,.7,x+1,.12,-12.1,mat("#f8fafc"));}
  for(const x of [-7,7]){const pole=new THREE.Mesh(new THREE.CylinderGeometry(.07,.1,4,10),trim);pole.position.set(x,2,-13);outdoor.add(pole);const lamp=new THREE.PointLight(0xfff1c2,18,10);lamp.position.set(x,4,-13);outdoor.add(lamp);}
  const yard=new THREE.Mesh(new THREE.PlaneGeometry(38,34),mat("#79a96b")); yard.rotation.x=-Math.PI/2; yard.position.set(0,-.12,-22); outdoor.add(yard);
  const road=new THREE.Mesh(new THREE.PlaneGeometry(8,34),mat("#596579")); road.rotation.x=-Math.PI/2; road.position.set(0,-.08,-22); outdoor.add(road);
  for(let i=0;i<7;i++){const tree=new THREE.Group();const trunk=new THREE.Mesh(new THREE.CylinderGeometry(.16,.22,1.3,8),mat("#80532e"));trunk.position.y=.65;tree.add(trunk);const crown=new THREE.Mesh(new THREE.SphereGeometry(.85,10,8),mat("#34834b"));crown.position.y=1.65;tree.add(crown);tree.position.set(i%2? -12:12,.0,-10-Math.floor(i/2)*8);outdoor.add(tree);}

  const floor= new THREE.Mesh(new THREE.BoxGeometry(16,.35,12),mat("#b8c9df",.32,.08));floor.position.y=-.2;floor.receiveShadow=true;root.add(floor);
  const ceiling=new THREE.Mesh(new THREE.PlaneGeometry(15.8,11.8),mat("#f4f7fb",.88));ceiling.rotation.x=Math.PI/2;ceiling.position.set(0,4.05,0);root.add(ceiling);
  for(const x of [-7,-3.5,0,3.5,7]){const beam=new THREE.Mesh(new RoundedBoxGeometry(.08,.12,11.4,3,.025),trim);beam.position.set(x,3.88,0);root.add(beam);}

  const wall=(w:number,h:number,d:number,x:number,y:number,z:number,m:THREE.Material)=>{const o=new THREE.Mesh(new THREE.BoxGeometry(w,h,d),m);o.position.set(x,y,z);o.castShadow=true;o.receiveShadow=true;root.add(o);return o};
  wall(16,4,.25,0,2,-6,wallMat);wall(.25,4,12,-8,2,0,wallMat);wall(.25,4,12,8,2,0,wallMat);
  wall(15,.12,.3,0,4.08,-5.8,trim);wall(.12,4,11.5,-7.8,2,0,trim);
  const addText=(text:string,x:number,y:number,z:number,color="#66efff")=>{const canvas=document.createElement("canvas");canvas.width=512;canvas.height=96;const ctx=canvas.getContext("2d")!;ctx.clearRect(0,0,512,96);ctx.fillStyle=color;ctx.font="bold 48px Arial";ctx.textAlign="center";ctx.fillText(text.slice(0,22).toUpperCase(),256,65);const tex=new THREE.CanvasTexture(canvas);tex.colorSpace=THREE.SRGBColorSpace;const mesh=new THREE.Mesh(new THREE.PlaneGeometry(4.7,.55),new THREE.MeshBasicMaterial({map:tex,transparent:true}));mesh.position.set(x,y,z);root.add(mesh);};
  addText(storeName,0,3.35,-5.66);
  // Commercial gondola shelving with framed uprights, shelves, price rails and varied packaged products.
  const productMats=["#f97316","#ef4444","#0ea5e9","#8b5cf6","#16a34a","#eab308","#ec4899"].map(color=>mat(color,.38,.04));
  const labelMat=mat("#f8fafc",.45);
  for(let row=0;row<3;row++){
   const z=-3.9+row*2.25;
   for(let col=0;col<2;col++){
    const x=-5.35+col*3.35;
    // Open commercial gondola with slim end panels instead of a solid block.
    wall(2.58,.075,.72,x,2.18,z,shelf);
    wall(2.48,1.72,.07,x,1.18,z+.36,shelf);
    for(const end of [-1,1]){
     const cap=new THREE.Mesh(new RoundedBoxGeometry(.13,2.18,.78,4,.055),trim);
     cap.position.set(x+end*1.31,1.12,z);cap.castShadow=true;cap.receiveShadow=true;root.add(cap);
     for(let slot=0;slot<5;slot++){const rail=new THREE.Mesh(new THREE.BoxGeometry(.018,.16,.012),mat("#8da6c4",.5,.35));rail.position.set(x+end*1.31,.42+slot*.38,z-.402);root.add(rail);}
    }
    for(const side of [-1,1])for(const postX of [-1.32,1.32]){
     const upright=new THREE.Mesh(new THREE.BoxGeometry(.09,2.25,.12),trim);upright.position.set(x+postX,1.15,z+side*.42);upright.castShadow=true;root.add(upright);
    }
    for(let level=0;level<4;level++){
     const y=.28+level*.55;
     wall(2.72,.075,.9,x,y,z,trim);
     wall(2.7,.13,.045,x,y-.09,z-.47,mat("#dbeafe"));
     for(let k=0;k<7;k++){
      const px=x-1.12+k*.37,py=y+.16,pz=z-.08;
      const kind=(k+level+row+col)%4,material=productMats[(k*2+level+row)%productMats.length];
      const packageGroup=new THREE.Group();
      if(kind===0){
       const can=new THREE.Mesh(new THREE.CylinderGeometry(.09,.095,.32,20),material);can.position.y=.17;packageGroup.add(can);
       const top=new THREE.Mesh(new THREE.CylinderGeometry(.075,.075,.018,20),mat("#dbeafe",.22,.72));top.position.y=.34;packageGroup.add(top);
       const rim=new THREE.Mesh(new THREE.TorusGeometry(.085,.009,8,24),labelMat);rim.rotation.x=Math.PI/2;rim.position.y=.33;packageGroup.add(rim);
      }else if(kind===1){
       const carton=new THREE.Mesh(new RoundedBoxGeometry(.22,.31,.19,4,.035),material);carton.position.y=.16;packageGroup.add(carton);
       const topFold=new THREE.Mesh(new THREE.BoxGeometry(.15,.012,.12),labelMat);topFold.position.set(0,.318,0);packageGroup.add(topFold);
      }else if(kind===2){
       const bottle=new THREE.Mesh(new THREE.CylinderGeometry(.075,.105,.27,18),material);bottle.position.y=.15;packageGroup.add(bottle);
       const shoulder=new THREE.Mesh(new THREE.SphereGeometry(.078,16,10),material);shoulder.scale.set(1,.48,1);shoulder.position.y=.29;packageGroup.add(shoulder);
       const neck=new THREE.Mesh(new THREE.CylinderGeometry(.035,.045,.09,16),material);neck.position.y=.36;packageGroup.add(neck);
       const cap=new THREE.Mesh(new THREE.CylinderGeometry(.04,.04,.035,16),mat("#f8fafc",.3,.1));cap.position.y=.42;packageGroup.add(cap);
      }else{
       const pouch=new THREE.Mesh(new RoundedBoxGeometry(.2,.27,.13,4,.045),material);pouch.position.y=.14;pouch.rotation.z=.035;packageGroup.add(pouch);
       const seal=new THREE.Mesh(new THREE.BoxGeometry(.13,.025,.012),labelMat);seal.position.set(0,.25,-.071);packageGroup.add(seal);
      }
      const label=new THREE.Mesh(new THREE.PlaneGeometry(.12,.075),new THREE.MeshBasicMaterial({color:"#fff7ed"}));label.position.set(0,.17,-.101);packageGroup.add(label);
      packageGroup.position.set(px,py-.16,pz);packageGroup.rotation.y=(k%3-1)*.055;
      packageGroup.traverse(part=>{if(part instanceof THREE.Mesh){part.castShadow=true;part.receiveShadow=true;}});
      root.add(packageGroup);
     }
    }
   }
  }
  // Bright tiled floor and large front windows make the shop read as a real retail interior.
  for(let x=-7;x<=7;x+=1.4){const line=new THREE.Mesh(new THREE.BoxGeometry(.012,.006,10.8),mat("#b9c9dc"));line.position.set(x,.0,0);root.add(line);}
  for(let z=-5;z<=5;z+=1.35){const line=new THREE.Mesh(new THREE.BoxGeometry(15.4,.006,.012),mat("#b9c9dc"));line.position.set(0,.0,z);root.add(line);}
  for(const x of [-6.5,-3.2,0,3.2,6.5]){const window=new THREE.Mesh(new THREE.PlaneGeometry(2.5,2.6),new THREE.MeshStandardMaterial({color:"#9bdcf5",roughness:.2,metalness:.1,transparent:true,opacity:.38}));window.position.set(x,2.1,-5.82);root.add(window);}
  for(const x of [-6,-2,2,6]){const light=new THREE.Mesh(new THREE.BoxGeometry(1.5,.07,.45),new THREE.MeshBasicMaterial({color:"#fef3c7"}));light.position.set(x,3.88,-.4);root.add(light);}
  // central gondola
  wall(2.7,1.25,.95,0,.68,0,wood);for(let i=0;i<4;i++){const crate=wall(.48,.38,.7,-.9+i*.6,1.48,0,[ "#fbbf24","#fb7185","#38bdf8","#4ade80"].map(c=>mat(c))[i]);crate.rotation.y=.08;}
  // Detailed checkout lane: conveyor, scanner, customer-facing display and payment terminal.
  const checkoutBlue=mat("#174a7e",.3,.28),checkoutDark=mat("#142338",.28,.35),steel=mat("#a9bacb",.24,.7);
  wall(2.55,.92,1.12,5,.48,-2,checkoutBlue);
  wall(2.62,.12,1.2,5,.99,-2,checkoutDark);
  wall(1.45,.09,.72,4.62,1.12,-2,steel);
  wall(.72,.1,.72,5.58,1.12,-2,checkoutDark);
  const scannerBeam=new THREE.Mesh(new THREE.BoxGeometry(.5,.012,.16),new THREE.MeshBasicMaterial({color:"#fb7185"}));scannerBeam.position.set(5.02,1.36,-2.02);root.add(scannerBeam);
  const scannerGlass=new THREE.Mesh(new RoundedBoxGeometry(.54,.025,.2,4,.025),new THREE.MeshStandardMaterial({color:"#fb7185",emissive:"#fb7185",emissiveIntensity:.45,metalness:.4,roughness:.2}));scannerGlass.position.set(5.02,1.31,-2.02);root.add(scannerGlass);
  const displayStand=new THREE.Mesh(new RoundedBoxGeometry(.13,.34,.13,4,.025),checkoutDark);displayStand.position.set(5.82,1.28,-2.15);root.add(displayStand);
  const display=new THREE.Mesh(new RoundedBoxGeometry(.72,.43,.09,5,.04),checkoutDark);display.position.set(5.82,1.58,-2.15);root.add(display);
  const displayScreen=new THREE.Mesh(new THREE.PlaneGeometry(.59,.29),new THREE.MeshBasicMaterial({color:"#67e8f9"}));displayScreen.position.set(5.82,1.59,-2.099);root.add(displayScreen);
  const terminal=new THREE.Mesh(new RoundedBoxGeometry(.34,.16,.28,4,.035),checkoutDark);terminal.position.set(4.42,1.2,-1.65);root.add(terminal);
  const terminalScreen=new THREE.Mesh(new THREE.PlaneGeometry(.22,.11),new THREE.MeshBasicMaterial({color:"#a7f3d0"}));terminalScreen.position.set(4.42,1.285,-1.505);root.add(terminalScreen);
  for(let i=0;i<5;i++){const roller=new THREE.Mesh(new THREE.CylinderGeometry(.035,.035,.66,16),steel);roller.rotation.z=Math.PI/2;roller.position.set(4.1+i*.22,1.2,-2);root.add(roller);}
  const checkoutTrim=new THREE.Mesh(new RoundedBoxGeometry(2.58,.12,.06,4,.025),neon);checkoutTrim.position.set(5,.18,-1.43);root.add(checkoutTrim);
  // entrance frame and floor path
  wall(3,.12,.18,0,.08,5.75,neon);
  const path= new THREE.Mesh(new THREE.PlaneGeometry(3,5),mat("#d5e8ff"));path.rotation.x=-Math.PI/2;path.position.set(0,.0,3.1);root.add(path);
  // decorative lamps
  for(const x of [-5,0,5]){const pole=new THREE.Mesh(new THREE.CylinderGeometry(.06,.08,2.6,10),trim);pole.position.set(x,3.1,-4.8);root.add(pole);const lamp=new THREE.PointLight(0x8beeff,14,6);lamp.position.set(x,3.8,-4.6);root.add(lamp);}
  // Shoppers follow aisle-to-checkout waypoints, pause at displays, then return to the queue.
  type ShopperAgent={group:THREE.Group;legs:THREE.Mesh[];arms:THREE.Mesh[];route:THREE.Vector3[];target:number;wait:number;phase:"browsing"|"queue"|"checkout"|"leaving";basket:THREE.Object3D};
  const shoppers:ShopperAgent[]=[];const queueLine:ShopperAgent[]=[];const count=Math.max(3,Math.min(10,Math.ceil(customers/7)||3));
  const routes=[[new THREE.Vector3(-6,0,3.8),new THREE.Vector3(-5.5,0,-3.4),new THREE.Vector3(-1.8,0,-.2),new THREE.Vector3(3.4,0,-1.7),new THREE.Vector3(0,0,4.4)],[new THREE.Vector3(0,0,4.4),new THREE.Vector3(-2,0,-1.8),new THREE.Vector3(1.5,0,-3.3),new THREE.Vector3(4.1,0,-1.7),new THREE.Vector3(0,0,4.4)],[new THREE.Vector3(6,0,3.8),new THREE.Vector3(5.5,0,-3.3),new THREE.Vector3(1,0,.3),new THREE.Vector3(4.8,0,-1.7),new THREE.Vector3(0,0,4.4)]];
  for(let i=0;i<count;i++){
   const g=new THREE.Group(),shirt=mat(["#2563eb","#e11d48","#059669","#8b5cf6","#ea580c"][i%5]),skin=mat("#d9a783");
   const torso=new THREE.Mesh(new RoundedBoxGeometry(.43,.58,.27,5,.12),shirt);torso.position.y=.82;g.add(torso);
   const collar=new THREE.Mesh(new THREE.TorusGeometry(.105,.025,8,18),mat("#f8fafc"));collar.position.set(0,1.09,0);collar.rotation.x=Math.PI/2;g.add(collar);
   const head=new THREE.Mesh(new THREE.SphereGeometry(.185,20,16),skin);head.position.y=1.31;g.add(head);
   const hair=new THREE.Mesh(new THREE.SphereGeometry(.195,18,12,0,Math.PI*2,0,Math.PI*.62),mat(["#34251e","#171717","#5b3425"][i%3]));hair.position.y=1.37;g.add(hair);
   const eyesMat=mat("#202938",.35),eyeWhite=mat("#f8fafc",.25);
   for(const side of [-1,1]){const eye=new THREE.Mesh(new THREE.SphereGeometry(.025,10,8),eyeWhite);eye.position.set(side*.065,1.32,-.166);g.add(eye);const pupil=new THREE.Mesh(new THREE.SphereGeometry(.012,8,6),eyesMat);pupil.position.set(side*.065,1.32,-.188);g.add(pupil);}
   const legs:THREE.Mesh[]=[],arms:THREE.Mesh[]=[];
   for(const side of [-1,1]){
    const leg=new THREE.Mesh(new THREE.CapsuleGeometry(.07,.34,5,10),mat(i%2?"#263449":"#334155"));leg.position.set(side*.115,.29,0);g.add(leg);legs.push(leg);
    const shoe=new THREE.Mesh(new RoundedBoxGeometry(.12,.09,.22,3,.035),mat("#111827"));shoe.position.set(side*.115,.075,-.045);g.add(shoe);
    const arm=new THREE.Mesh(new THREE.CapsuleGeometry(.065,.29,5,10),shirt);arm.position.set(side*.255,.79,0);arm.rotation.z=side*.14;g.add(arm);arms.push(arm);
    const hand=new THREE.Mesh(new THREE.SphereGeometry(.065,12,10),skin);hand.position.set(side*.27,.57,-.015);g.add(hand);
   }
   const basket=new THREE.Group();const basketBody=new THREE.Mesh(new RoundedBoxGeometry(.34,.2,.28,3,.035),mat("#eab308"));basketBody.position.y=.58;basket.add(basketBody);const basketHandle=new THREE.Mesh(new THREE.TorusGeometry(.13,.018,8,18,Math.PI),mat("#7c4a18"));basketHandle.position.set(0,.69,0);basket.add(basketHandle);basket.position.x=.31;g.add(basket);
   g.position.copy(routes[i%routes.length][0]);root.add(g);shoppers.push({group:g,legs,arms,route:routes[i%routes.length],target:1,wait:35+i*17,phase:"browsing",basket});
  }
  // Third-person controller with animated humanoid GLB characters; local procedural models remain as offline fallback.
  let dragging=false,lastX=0,lastY=0,yaw=0,pitch=0;
  const player=new THREE.Vector3(0,0,4.8);playerRef.current=player;const keys=new Set<string>();
  const avatar=new THREE.Group();root.add(avatar);
  // Visible physical cargo: carried stock stays attached to the avatar while walking.
  const carriedVisual=new THREE.Group();carriedVisual.position.set(.34,.92,-.42);carriedVisual.rotation.x=-.12;carriedVisual.visible=false;avatar.add(carriedVisual);carriedVisualRef.current=carriedVisual;
  const cargoBox=new THREE.Mesh(new THREE.BoxGeometry(.48,.34,.34),mat("#c084fc"));cargoBox.castShadow=true;carriedVisual.add(cargoBox);heldCartonRef.current=cargoBox;
  const cargoLabel=new THREE.Mesh(new THREE.BoxGeometry(.3,.12,.012),mat("#fef3c7"));cargoLabel.position.set(0,.02,-.177);carriedVisual.add(cargoLabel);
  for(let i=0;i<2;i++){const can=new THREE.Mesh(new THREE.CylinderGeometry(.065,.065,.23,12),productMats[(i+2)%productMats.length]);can.position.set(i===0?-.12:.12,.27,0);can.castShadow=true;carriedVisual.add(can);}
  // Always render a complete local player before the remote GLB finishes loading.
  const playerFallback=new THREE.Group();avatar.add(playerFallback);avatar.visible=true;
  const playerBody=new THREE.Mesh(new RoundedBoxGeometry(.48,.64,.3,5,.13),mat("#0ea5e9"));playerBody.position.y=.84;playerFallback.add(playerBody);
  const playerHead=new THREE.Mesh(new THREE.SphereGeometry(.205,20,16),mat("#d9a783"));playerHead.position.y=1.36;playerFallback.add(playerHead);
  const playerHair=new THREE.Mesh(new THREE.SphereGeometry(.21,18,12,0,Math.PI*2,0,Math.PI*.62),mat("#263449"));playerHair.position.y=1.43;playerFallback.add(playerHair);
  const playerEyeMat=mat("#f8fafc",.2),playerPupilMat=mat("#111827",.3);
  for(const side of [-1,1]){const eye=new THREE.Mesh(new THREE.SphereGeometry(.027,10,8),playerEyeMat);eye.position.set(side*.07,1.37,-.185);playerFallback.add(eye);const pupil=new THREE.Mesh(new THREE.SphereGeometry(.013,8,6),playerPupilMat);pupil.position.set(side*.07,1.37,-.207);playerFallback.add(pupil);}
  for(const side of [-1,1]){
   const leg=new THREE.Mesh(new THREE.CapsuleGeometry(.075,.37,5,10),mat("#263449"));leg.position.set(side*.12,.29,0);playerFallback.add(leg);
   const shoe=new THREE.Mesh(new RoundedBoxGeometry(.14,.1,.23,3,.035),mat("#111827"));shoe.position.set(side*.12,.075,-.045);playerFallback.add(shoe);
   const arm=new THREE.Mesh(new THREE.CapsuleGeometry(.07,.3,5,10),mat("#0ea5e9"));arm.position.set(side*.27,.83,0);arm.rotation.z=side*.14;playerFallback.add(arm);
   const hand=new THREE.Mesh(new THREE.SphereGeometry(.065,12,10),mat("#d9a783"));hand.position.set(side*.28,.59,0);playerFallback.add(hand);
  }
  // Retail-first character presentation: do not load the unrelated military Soldier.glb.
  // Keep the locally modeled cashier/player and shoppers visible so the scene reads as a retail simulation.
  serveNextRef.current=()=>{const waiting=queueLine.shift();if(!waiting)return false;waiting.phase="leaving";waiting.target=4;waiting.wait=0;queueLine.forEach((agent,index)=>{agent.group.position.set(4.1,0,-1.7+index*.62);agent.phase=index===0?"checkout":"queue";agent.wait=Infinity;});queueRef.current=queueLine.length;setQueueCount(queueRef.current);return true;};
  const clock=new THREE.Clock();
  const down=(e:PointerEvent)=>{dragging=true;lastX=e.clientX;lastY=e.clientY;renderer.domElement.setPointerCapture(e.pointerId);};
  const move=(e:PointerEvent)=>{if(!dragging)return;yaw-=(e.clientX-lastX)*.0045;pitch=THREE.MathUtils.clamp(pitch-(e.clientY-lastY)*.003,-.85,.85);lastX=e.clientX;lastY=e.clientY;};
  const up=()=>{dragging=false;};
  const keydown=(e:KeyboardEvent)=>{if(["w","a","s","d","ArrowUp","ArrowDown","ArrowLeft","ArrowRight"].includes(e.key)){keys.add(e.key.toLowerCase());e.preventDefault();}};
  const keyup=(e:KeyboardEvent)=>keys.delete(e.key.toLowerCase());
  window.addEventListener("keydown",keydown);window.addEventListener("keyup",keyup);
  renderer.domElement.addEventListener("pointerdown",down);renderer.domElement.addEventListener("pointermove",move);renderer.domElement.addEventListener("pointerup",up);renderer.domElement.addEventListener("pointercancel",up);
  const resize=()=>{const w=el.clientWidth,h=Math.max(360,Math.min(620,el.clientWidth*.78));renderer.setSize(w,h,false);camera.aspect=w/h;camera.updateProjectionMatrix();};const observer=new ResizeObserver(resize);observer.observe(el);resize();
  let frame=0;let alive=true;const animate=()=>{if(!alive)return;frame++;const delta=Math.min(clock.getDelta(),.05);const moveScale=delta*60;const forwardRaw=(keys.has("w")||keys.has("arrowup")?-1:0)+(keys.has("s")||keys.has("arrowdown")?1:0)-moveInput.current.y;const sideRaw=(keys.has("d")||keys.has("arrowright")?1:0)-(keys.has("a")||keys.has("arrowleft")?1:0)+moveInput.current.x;const inputLength=Math.hypot(forwardRaw,sideRaw);const inputFactor=inputLength>1?1/inputLength:1;const forward=forwardRaw*inputFactor;const side=sideRaw*inputFactor;const dir=new THREE.Vector3(Math.sin(yaw),0,-Math.cos(yaw));const right=new THREE.Vector3(Math.cos(yaw),0,Math.sin(yaw));const oldX=player.x,oldZ=player.z;player.addScaledVector(dir,forward*.075*moveScale);player.addScaledVector(right,side*.075*moveScale);player.x=THREE.MathUtils.clamp(player.x,-(outsideMode.current?17:7.1),outsideMode.current?17:7.1);player.z=THREE.MathUtils.clamp(player.z,outsideMode.current?-38:-7.8,outsideMode.current?-9.2:5.2);if(!outsideMode.current){const blocked=[[-5.35,-3.9],[-2,-3.9],[-5.35,-1.65],[-2,-1.65],[-5.35,.6],[-2,.6],[5,-2],[0,0]].some(([x,z])=>Math.abs(player.x-x)<1.15&&Math.abs(player.z-z)<.68);if(blocked){player.x=oldX;player.z=oldZ;}}avatar.position.copy(player);avatar.rotation.y=yaw;const playerMoving=inputLength>.05;const gait=playerMoving?Math.sin(frame*.22*moveScale):0;playerFallback.children.forEach((part,index)=>{if(index>=3)part.rotation.x=index===3?gait*.65:-gait*.65;});playerFallback.position.y=playerMoving?Math.abs(Math.sin(frame*.22*moveScale))*.045:0;const stockDistance=Math.hypot(player.x+5.6,player.z-4.5);const shelfDistance=Math.min(...[-3.8,-1.6,.6].flatMap(z=>[-5.5,-2].map(x=>Math.hypot(player.x-x,player.z-z))));const posDistance=Math.hypot(player.x-5,player.z+2);const zone=stockDistance<1.8?"stock":shelfDistance<1.8?"shelf":posDistance<2?"pos":"none";if(zone!==nearbyRef.current){nearbyRef.current=zone;setNearbyZone(zone);}const followDistance=4.6;const followHeight=2.65;camera.position.set(player.x-Math.sin(yaw)*followDistance,player.y+followHeight,player.z+Math.cos(yaw)*followDistance);const viewDirection=new THREE.Vector3(Math.sin(yaw),Math.sin(pitch)*.55,-Math.cos(yaw));camera.lookAt(new THREE.Vector3(player.x,player.y+1.05,player.z).add(viewDirection.multiplyScalar(1.15)));shoppers.forEach((agent,i)=>{if(agent.wait>0){agent.wait--;agent.phase=agent.target===3?"checkout":"browsing";agent.legs.forEach(leg=>{leg.rotation.x=0;});agent.arms.forEach(arm=>{arm.rotation.x=agent.phase==="checkout"?-.85:0;});return;}const target=agent.route[agent.target];const dx=target.x-agent.group.position.x,dz=target.z-agent.group.position.z,dist=Math.hypot(dx,dz);if(dist<.18){agent.target++;if(agent.target>=agent.route.length){agent.target=0;agent.phase="browsing";agent.wait=45+i*12;}else if(agent.target===3){agent.phase="queue";if(!queueLine.includes(agent)&&queueLine.length<10){queueLine.push(agent);const slot=queueLine.length-1;agent.group.position.set(4.1,0,-1.7+slot*.62);queueRef.current=queueLine.length;setQueueCount(queueRef.current);}agent.wait=Infinity;}else if(agent.target===4){agent.phase="leaving";agent.wait=10;}else{agent.phase="browsing";agent.wait=24+i*8;}}else{const speed=.026*moveScale;agent.group.position.x+=dx/dist*speed;agent.group.position.z+=dz/dist*speed;agent.group.rotation.y=Math.atan2(dx,dz);const swing=Math.sin(frame*.18*moveScale+i)*.48;agent.legs[0].rotation.x=swing;agent.legs[1].rotation.x=-swing;agent.arms[0].rotation.x=-swing*.7;agent.arms[1].rotation.x=swing*.7;}agent.group.position.y=0;});renderer.render(scene,camera);requestAnimationFrame(animate);};const raf=requestAnimationFrame(animate);
  return()=>{alive=false;outdoorRef.current=null;carriedVisualRef.current=null;heldCartonRef.current=null;serveNextRef.current=null;cancelAnimationFrame(raf);observer.disconnect();renderer.domElement.removeEventListener("pointerdown",down);renderer.domElement.removeEventListener("pointermove",move);renderer.domElement.removeEventListener("pointerup",up);renderer.domElement.removeEventListener("pointercancel",up);window.removeEventListener("keydown",keydown);window.removeEventListener("keyup",keyup);renderer.dispose();scene.traverse(o=>{if(o instanceof THREE.Mesh){o.geometry.dispose();const m=o.material;if(Array.isArray(m))m.forEach(v=>v.dispose());else m.dispose();}});el.removeChild(renderer.domElement);};
 },[storeName,customers]);
 return <div className="overflow-hidden rounded-xl border border-cyan-900/60 bg-[#101b35]">
  <div className="flex items-center justify-between px-3 py-2 text-[10px] font-semibold text-cyan-100"><span>MINIMARKET 3D · JOYSTICK KIRI: GERAK · TOMBOL KANAN: AKSI</span><span>HARI {day} · {stock} STOK</span></div>
  <div ref={host} className="w-full touch-none" />
  <div className="grid grid-cols-2 gap-2 p-3 text-[11px] text-white sm:grid-cols-4">
   <button disabled={nearbyZone!=="stock"} onClick={()=>{if(carried<3){setCarried(v=>v+1);heldCartonRef.current&&(heldCartonRef.current.visible=true);setMission("Bawa barang ke rak dan isi persediaan.");setHint("Barang berhasil diambil dari gudang.");}else setHint("Kapasitas angkut penuh. Isi rak terlebih dahulu.");}} className="rounded-lg bg-amber-500/25 p-2 font-bold disabled:opacity-35" >📦 {nearbyZone==="stock"?"Ambil barang":"Dekati gudang"} ({carried}/3)</button>
   <button disabled={nearbyZone!=="shelf"} onClick={()=>{if(carried>0){if(onRestock(carried)){setShelfUnits(v=>v+carried);setCarried(0);if(heldCartonRef.current)heldCartonRef.current.visible=false;setMission("Layani pelanggan di kasir.");setHint("Barang masuk ke inventaris bisnis dan rak toko.");}else setHint("Kas tidak cukup untuk memindahkan stok dari pemasok.");}else setHint("Ambil barang dari gudang dahulu.");}} className="rounded-lg bg-emerald-500/25 p-2 font-bold disabled:opacity-35">🛒 {nearbyZone==="shelf"?"Isi rak":"Dekati rak"} ({shelfUnits})</button>
   <button disabled={nearbyZone!=="pos"||queueCount<1} onClick={()=>{if(queueRef.current<1||!serveNextRef.current){setHint("Belum ada pelanggan yang mengantre.");return;}if(shelfUnits>0){if(onSale()){serveNextRef.current();setShelfUnits(v=>Math.max(0,v-1));setServed(v=>v+1);setMission("Layani pelanggan berikutnya.");setHint("Transaksi POS berhasil dan nilai penjualan mengikuti harga produk di laporan bisnis.");}else setHint("Tidak ada stok yang bisa dijual.");}else setHint("Stok kosong. Restock dahulu.");}} className="rounded-lg bg-sky-500/25 p-2 font-bold disabled:opacity-35">💳 {nearbyZone==="pos"?"Layani antrean":"Dekati kasir"} ({served} · antre {queueCount})</button>
   <button onClick={()=>{const next=!outsideMode.current;outsideMode.current=next;if(outdoorRef.current)outdoorRef.current.visible=next;if(next){playerRef.current?.set(0,0,-10.2);setHint("Kamu keluar melalui pintu depan. Jelajahi trotoar, parkir, dan area sekitar toko.");}else{playerRef.current?.set(0,0,4.8);setHint("Kamu kembali masuk ke minimarket.");}setOutside(next);}} className="rounded-lg bg-violet-500/25 p-2 font-bold">🌳 {outside?"Masuk toko":"Area luar"}</button>
   <div className="col-span-2 rounded-lg bg-black/25 p-2 sm:col-span-4"><b>Misi:</b> {mission} · <b>Penjualan:</b> {served} transaksi tercatat</div>
  </div>
  <div className="grid grid-cols-[1fr_auto_1fr] items-end gap-2 px-3 pt-3 pb-2 text-white">
   <div className="flex flex-col items-center gap-1"><span className="text-[9px] font-extrabold tracking-widest text-cyan-200">GERAK</span><div aria-label="Joystick kiri untuk bergerak" className="relative flex h-[104px] w-[104px] touch-none select-none items-center justify-center rounded-full border-2 border-cyan-200/50 bg-slate-700/70 shadow-inner" onPointerDown={e=>{e.currentTarget.setPointerCapture(e.pointerId);const r=e.currentTarget.getBoundingClientRect();moveInput.current={x:THREE.MathUtils.clamp((e.clientX-r.left-r.width/2)/(r.width/2),-1,1),y:THREE.MathUtils.clamp((e.clientY-r.top-r.height/2)/(r.height/2),-1,1)};}} onPointerMove={e=>{if(!e.currentTarget.hasPointerCapture(e.pointerId))return;const r=e.currentTarget.getBoundingClientRect();moveInput.current={x:THREE.MathUtils.clamp((e.clientX-r.left-r.width/2)/(r.width/2),-1,1),y:THREE.MathUtils.clamp((e.clientY-r.top-r.height/2)/(r.height/2),-1,1)};}} onPointerUp={()=>{moveInput.current={x:0,y:0};}} onPointerCancel={()=>{moveInput.current={x:0,y:0};}}><span className="pointer-events-none text-3xl text-cyan-100">✥</span></div></div>
   <div className="max-w-[112px] pb-1 text-center text-[9px] leading-4 text-cyan-100">{hint}</div>
   <div className="flex flex-col items-center gap-2"><span className="text-[9px] font-extrabold tracking-widest text-cyan-200">AKSI</span>
    <div className="grid grid-cols-2 gap-2">
     <button aria-label="Ambil barang" disabled={nearbyZone!=="stock"||carried>=3} onClick={()=>{if(carried<3){setCarried(v=>v+1);heldCartonRef.current&&(heldCartonRef.current.visible=true);setMission("Bawa barang ke rak dan isi persediaan.");setHint("Barang berhasil diambil dari gudang.");}else setHint("Kapasitas angkut penuh.");}} className="h-12 w-12 rounded-full border border-amber-200/60 bg-amber-500/80 text-xl shadow-lg disabled:opacity-30">📦</button>
     <button aria-label="Isi rak" disabled={nearbyZone!=="shelf"||carried<1} onClick={()=>{if(carried>0){if(onRestock(carried)){setShelfUnits(v=>v+carried);setCarried(0);if(heldCartonRef.current)heldCartonRef.current.visible=false;setMission("Layani pelanggan di kasir.");setHint("Barang masuk ke rak toko.");}else setHint("Kas tidak cukup untuk restock.");}}} className="h-12 w-12 rounded-full border border-emerald-200/60 bg-emerald-600/80 text-xl shadow-lg disabled:opacity-30">🛒</button>
     <button aria-label="Layani pelanggan dan berikan kembalian" disabled={nearbyZone!=="pos"||queueCount<1||shelfUnits<1} onClick={()=>{if(queueRef.current>0&&serveNextRef.current&&shelfUnits>0){if(onSale()){serveNextRef.current();setShelfUnits(v=>Math.max(0,v-1));setServed(v=>v+1);setMission("Layani pelanggan berikutnya.");setHint("Pembayaran diterima. Kembalian dihitung otomatis oleh kasir.");}else setHint("Tidak ada stok yang bisa dijual.");}}} className="col-span-2 h-12 rounded-full border border-sky-200/60 bg-sky-600/90 px-3 text-xs font-black shadow-lg disabled:opacity-30">💳 KASIR / KEMBALIAN</button>
    </div>
   </div>
  </div>
  <div className="grid grid-cols-3 gap-2 p-3 pt-1">{["Rak & persediaan","Kasir & penjualan","Promosi toko"].map((z,i)=><button key={z} onClick={()=>{onZone(z);setHint("Area dipilih: "+z+". Lanjutkan aksi melalui panel operasional.");}} className="rounded-lg bg-white/10 px-2 py-2 text-[10px] font-semibold text-white hover:bg-cyan-900/60">{["🛒 Rak","💳 Kasir","🎯 Promo"][i]}</button>)}</div>
 </div>;
}
