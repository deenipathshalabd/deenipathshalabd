
document.getElementById('trialForm').addEventListener('submit',function(e){
 e.preventDefault(); const d=Object.fromEntries(new FormData(this).entries());
 const msg=`Assalamu Alaikum, I would like to book a Free Trial Class.%0AStudent: ${encodeURIComponent(d.student)}%0AGuardian: ${encodeURIComponent(d.guardian||'-')}%0ACategory: ${encodeURIComponent(d.category)}%0ACourse: ${encodeURIComponent(d.course)}%0APreferred Teacher: ${encodeURIComponent(d.teacher||'No preference')}%0ACountry: ${encodeURIComponent(d.country)}%0AWhatsApp: ${encodeURIComponent(d.whatsapp)}%0APreferred Time: ${encodeURIComponent(d.time||'Flexible')}%0AMessage: ${encodeURIComponent(d.message||'-')}`;
 window.open('https://wa.me/8801988076357?text='+msg,'_blank','noopener');
});
