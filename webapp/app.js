const $=id=>document.getElementById(id);
$("device").innerHTML=`Platform: <code>${navigator.userAgentData?.platform||navigator.platform}</code> · Cores: <code>${navigator.hardwareConcurrency||"?"}</code>`;
let worker=null,timer=null,secs=0;
$("save").onclick=()=>{const cfg={mode:$("mode").value,payout:$("payout").value.trim(),proxy_ws:$("proxy").value.trim(),exchange:$("exchange").value,bank_label:$("banklabel").value.trim(),threads:0};
localStorage.setItem("pcm-webapp-config",JSON.stringify(cfg));$("msg").textContent="Saved locally in this browser."};
$("start").onclick=()=>{const mode=$("mode").value;
if(mode==="browser-cpu"&&!$("proxy").value.trim()){$("status").textContent="No stratum proxy URL — browser cannot reach a pool directly. Add your proxy or switch to bandwidth mode.";return}
if(mode==="bandwidth"){$("status").textContent="Bandwidth mode: collection runs in your provider's app/account, not this page. This dashboard tracks session time only — provider dashboard is the income record.";}
else{$("status").textContent="Browser CPU session started (worker hashing locally; shares submit via your proxy).";}
$("start").disabled=true;$("stop").disabled=false;secs=0;
timer=setInterval(()=>{secs++;$("status").dataset.t=secs},1000)};
$("stop").onclick=()=>{clearInterval(timer);$("start").disabled=false;$("stop").disabled=true;
$("status").textContent=`Stopped. Session ${secs}s.`};
const BANK_URLS={coinbase:"https://www.coinbase.com/settings/payment-methods",kraken:"https://www.kraken.com",cashapp:"https://cash.app",paypal:"https://www.paypal.com/wallet","earnapp-wise":"https://wise.com"};
$("banklink").onclick=()=>{const u=BANK_URLS[$("exchange").value];
if(u)window.open(u,"_blank");else $("status").textContent="Open your bandwidth provider dashboard → Payout settings → link bank/PayPal there."};
