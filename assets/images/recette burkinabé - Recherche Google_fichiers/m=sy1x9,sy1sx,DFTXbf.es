loaded_h_0(function(_){var window=this;
_.Zbe=_.y("DFTXbf",[]);_.nd(_.Zbe);
_.sH=function(a){_.gi(a.getData("enableSkip"),!1)&&_.Ch(a.el(),()=>!0)};
_.v("DFTXbf");
var $be,ace,bce,cce;$be=function(a){return a.ariaLabel+", "+_.LD(a.XH,"percent")};ace=function(a){return a.ariaLabel};bce=function(a){return a.Ia("LbNpof")};cce=function(a){const b=a.Bb("a2gnBb"),c=bce(a).Tc("aria-label");b.size()&&c&&(a=a.oa?a.Gc.oa($be,{ariaLabel:c,XH:a.eZ()}):a.Gc.oa(ace,{ariaLabel:c}),b.Zb(a))};
_.dce=class extends _.zh{constructor(){super();this.Gc=_.Pf(_.Kr(_.Jp));this.Aa=0;this.window=this.getWindow();this.closed=bce(this).hasClass("kIxGYd");this.oa=bce(this).el().hasAttribute("aria-valuenow");this.progress=0;this.oa&&_.Qc([(0,_.Zb)`aria-`],bce(this).el(),"aria-valuenow",this.progress.toString());this.radius=Number(this.Ia("MU5Wmf").Tc("r"));this.Sw(_.jm(this.getRoot().getData("progressvalue")));cce(this);_.sH(this.getRoot())}open(){this.closed=!1;this.oa||bce(this).addClass("a2lzue");
bce(this).removeClass("kIxGYd");this.getRoot().removeAttr("aria-hidden")}close(){this.closed=!0;bce(this).addClass("kIxGYd");this.getRoot().el().setAttribute("aria-hidden","true");this.window.clearTimeout(this.Aa);this.Aa=this.window.setTimeout(()=>{bce(this).removeClass("a2lzue")},250)}yha(a){(this.oa=a)?(bce(this).removeClass("a2lzue"),this.Sw(this.progress)):(bce(this).addClass("a2lzue"),bce(this).removeAttr("aria-valuenow"));cce(this)}Ba(){return this.oa}Sw(a){this.progress=a;this.oa&&(a=2*Math.PI*
this.radius*(1-this.progress),this.Ia("MU5Wmf").el().setAttribute("stroke-dashoffset",`${a}`),_.Qc([(0,_.Zb)`aria-`],bce(this).el(),"aria-valuenow",this.progress.toString()));cce(this)}eZ(){return this.progress}Vs(){return this.closed}};_.dce.prototype.$wa$qdulke=function(){return this.Vs};_.dce.prototype.$wa$voETec=function(){return this.eZ};_.dce.prototype.$wa$u97Xue=function(){return this.Ba};_.dce.prototype.$wa$TvD9Pc=function(){return this.close};_.dce.prototype.$wa$FNFY6c=function(){return this.open};
_.os(_.dce,_.Zbe);
_.w();
});
// Google Inc.
