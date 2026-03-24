loaded_h_0(function(_){var window=this;
_.v("G6wU6e");
_.d5F=new _.Xf(_.b2a);
_.w();
_.dQ=class extends _.m{constructor(a){super(a)}QNb(){return _.Qe(this,_.yK,2)}};_.dQ.prototype.rb="X2sNs";
_.f4f=_.y("Wn3aEc",[]);
_.v("Wn3aEc");
var h4f;h4f=function(a){if((0,_.Y0f)(a))return a;if((0,_.ivd)(a)){let c,d;a=(c=a.Da())==null?void 0:(d=c.Aa())==null?void 0:d.getExtension(_.YP);if(!a)return null}let b;return a.getType()===1?(b=a.getImage())!=null?b:null:null};
_.i4f=class extends _.wi{static Sa(){return{Cf:{BFb:_.dQ}}}constructor(a){super();this.oa=a.Cf.BFb;this.Aa=_.Bf();this.Ba=_.Bf();this.results=new Map;a:{if(this.getData("vnora").Nb()){a=_.sm("WA6vPb",this.V$());if(a.length===1){a=Number(_.gg(a[0],"count"));break a}a=_.sm("LgL7He",this.V$());if(a.length===1){a=Number(_.gg(a[0],"count"));break a}}a=_.Cd(this.getData("count"),-1)}this.Ca=a}eda(){if(this.Ca<0){const a=this.oa?_.n(this.oa,_.yK,2):null;return a?_.Bg(a.RA()):_.Bg([])}return this.Aa.promise}RA(){return this.eda().then(a=>
a.map(h4f).filter(b=>b!=null))}PEc(){return this.Ba.promise}qee(){return this.PEc().then(a=>{const b=new Map;for(const [c,d]of a){a=c;const e=h4f(d);e&&b.set(a,e)}return b})}HD(a,b){b&&_.g4f(b)&&this.results.set(a,b);if(--this.Ca===0){this.Aa.resolve(Array.from(this.results.entries()).sort((c,d)=>_.zJa(c[0],d[0])).map(c=>c[1]));a=new Map;for(const [c,d]of this.results.entries()){b=c;const e=d;e&&a.set(b,e)}this.Ba.resolve(a)}}};_.Wr(_.f4f,_.i4f);
_.w();
_.HRr=_.y("Um3BXb",[_.f4f]);
_.YE=function(a,b=!1,c){var d=a.getRoot().el();_.Wg(d,"EormBc",new Otd(a,b,c))};var Otd=class{constructor(a,b,c){this.logVisibility=b;this.qI=c;this.Ega=a}};
_.v("Um3BXb");
var h5F,f5F,i5F;_.g5F=function({construct:a}){f5F.push({construct:a})};h5F=_.Vb(_.bK);f5F=[];
i5F=class extends _.ls{static Sa(){return{model:{maa:_.i4f},Cf:{QTc:_.bK}}}constructor(a){super(a.Oa);this.Aa=!this.getData("ni").Nb();this.Yr=a.Cf.QTc;if((this.Ca=this.getData("au").Nb())&&this.Yr){var b=(b=this.getRoot().closest(_.fo("jsname","uK8Ylc")).el())?_.gg(b,"ved"):null;const e=h5F(this.Yr.serialize());if(b&&e&&e.yk()){var c;(c=e.getImage())!=null&&_.ch(c,5,b)}this.Yr=e}a.model.maa.HD(this.getRoot().el(),this.Yr);_.YE(this);let d;(c=(d=this.Yr)==null?void 0:d.getImage())&&this.trigger("cEfxe",
c==null?void 0:c.getUniqueId());this.m2(a)}W4a(){let a,b;return(b=(a=this.Yr)==null?void 0:a.getImage())!=null?b:null}Da(a){var b=a.targetElement.parent();a=_.tm("srrRv",this.getRoot().el());b=_.qs(this,b.eq(0),"YsWoif").el();_.Pv([new _.Pn(b,"show")],{zc:b,userAction:9});_.Yg(b,"BUYwVb");a==null&&_.Tm(b,"display","inline-block")}Ea(a){const b=a.targetElement;a=a.targetElement.parent();a=_.qs(this,a.eq(0),"YsWoif").el();_.Pv([new _.Pn(a,"hide")],{zc:b.eq(0).el(),userAction:9});_.Tm(a,"display","none")}Oc(a){if(this.Yr&&
this.Yr.getId()){var b,c;(c=(b=a.event).preventDefault)==null||c.call(b);var d,e;(e=(d=a.event).stopPropagation)==null||e.call(d);this.trigger("PdWSXe",{Wt:a.event});var f;(a=(f=this.Yr)==null?void 0:f.getImage())&&this.trigger("Kc2lDe",a==null?void 0:a.getUniqueId())}}og(){this.notify("BUYwVb")}Hf(){this.Aa||(_.Pv([new _.Pn(this.getRoot().el(),"show")]),this.Aa=!0)}hidden(){}m2(a){for(const b of f5F)b.construct(this,a)}Ba(){this.notify("BUYwVb");const a=!_.Mzu;this.getRoot().setStyle("display",a?
"inline-flex":"unset");this.getRoot().removeAttr("aria-hidden");this.Hf()}};i5F.prototype.$wa$bNsLWe=function(){return this.Ba};i5F.prototype.$wa$L6cTce=function(){return this.hidden};i5F.prototype.$wa$TSZdd=function(){return this.Hf};i5F.prototype.$wa$AwdEqd=function(){return this.og};i5F.prototype.$wa$h5M12e=function(){return this.Oc};i5F.prototype.$wa$XEuVS=function(){return this.Ea};i5F.prototype.$wa$RrAr1=function(){return this.Da};i5F.prototype.$wa$TsqBdc=function(){return this.W4a};
_.ns(_.HRr,i5F);
var j5F=function(a,b,c,d){const e=a.Ya("tdeeNb");e.isEmpty()||(d=new _.df(_.bd(d.url)),c=d.get("imgrc")===c&&!d.get("imgdii")||d.get("vhid")===c,c||(a=a.getRoot(),e.hasClass("srrRv")&&(d=e.prev(),b.Nue(a,d))),e.toggleClass("srrRv",c))},l5F=function(a,b){if(!a.closest(g=>k5F.some(h=>g.classList.contains(h))).isEmpty()){var c=a.el().getBoundingClientRect();a=a.parent();a.hasClass("dECn0b")&&(a=a.closest(".T62xob"));var d=a.el().getBoundingClientRect();a=c.top===d.top;var e=Math.abs(d.bottom-c.bottom)<
8,f=Math.abs(d.left-c.left)<8;c=Math.abs(d.right-c.right)<8;b.toggleClass("Xn9Tkc",a&&f);b.toggleClass("oGwWse",a&&c);b.toggleClass("y0jvId",e&&c);b.toggleClass("lM9tvf",e&&f)}},k5F=["DhGrzc","l5X1Ye","o6uAG","OXEsB","T62xob"];
_.g5F({construct(a){const b=_.ti(a.getData("docid"));b&&(_.iBb?(document.addEventListener("viewerUpdated",f=>{f=f.detail.vhid.replace("e-","")===b;a.Ya("tdeeNb").toggleClass("srrRv",f)}),document.addEventListener("viewerClosed",()=>{a.Ya("tdeeNb").toggleClass("srrRv",!1)})):_.Bh(a,{service:{uHc:_.fQ,focus:_.d5F}}).then(f=>{const g=f.service.focus;f=f.service.uHc;f.addListener(h=>{j5F(a,g,b,h)});j5F(a,g,b,f.getState())},f=>void _.kf(f)));const c=a.getRoot();_.Rg(c.el(),"qWWJ8e",()=>{l5F(c,a.Ya("tdeeNb"))});
l5F(c,a.Ya("tdeeNb"));let d=null;const e=a.Ya("qQjpJ").el();e&&(e.addEventListener("mouseenter",()=>{d===null&&(d=(0,_.Un)(()=>{c.toggleClass("dB3j8",!0);d=null},50))}),e.addEventListener("mouseleave",()=>{d&&((0,_.Vn)(d),d=null);c.toggleClass("dB3j8",!1)}))}});
_.w();
_.Evr=_.y("Z2vhDb",[]);
_.v("Z2vhDb");
var GsD=_.GF("xg558"),HsD=_.GF("wCwf3e");var IsD=class extends _.ls{static Sa(){return{Kt:{ybc:GsD,Ylc:HsD}}}constructor(a){super(a.Oa);this.ybc=a.Kt.ybc;this.Ylc=a.Kt.Ylc}oa(a){this.ybc&&this.ybc(a)}Aa(a){this.Ylc&&this.Ylc(a)}};IsD.prototype.$wa$RAHB1d=function(){return this.Aa};IsD.prototype.$wa$rN5So=function(){return this.oa};_.ns(_.Evr,IsD);
_.w();
_.KRr=_.y("XN4wKf",[_.mr]);
_.v("XN4wKf");
var V5F=class extends _.ls{static Sa(){return{service:{uf:_.Zv}}}constructor(a){super(a.Oa);this.uf=a.service.uf}oa(){var a=this.getRoot().closest(_.eo("Lv2Cle"));_.gi(this.getData("irtcp"),!1)&&a.find(".ZGKPYc").setStyle("max-height","unset");const b=_.lo(a,"[data-ni]");_.Yg(a.el(),"XGRTMd");_.Yg(a.el(),"DdQV6c");this.getRoot().hide();_.Pv([new _.Pn(this.getRoot().el(),"hide")]);_.Qv(this.getRoot().el());a=_.lo(a,".aQ9ZH");a.show();_.Pv([new _.Pn(a.el(),"show")]);this.uf.cU(b);return!1}};
V5F.prototype.$wa$in3Ghc=function(){return this.oa};_.ns(_.KRr,V5F);
_.w();
});
// Google Inc.
