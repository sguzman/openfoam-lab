# Parse named OpenFOAM coefficient columns, not assumed column positions.
function number(x) { return x ~ /^[-+]?[0-9]+([.][0-9]*)?([eE][-+]?[0-9]+)?$/ || x ~ /^[-+]?[.][0-9]+([eE][-+]?[0-9]+)?$/ }
$1=="#" && $2=="Time" {
    cd=cl=0
    for(i=3;i<=NF;i++) { if($i=="Cd") cd=i-1; if($i=="Cl") cl=i-1 }
    next
}
$1 ~ /^#/ || NF==0 {next}
{
    if(!cd || !cl || !number($1) || !number($cd) || !number($cl) || (n && $1+0<=t[n])) { bad=1; next }
    n++; t[n]=$1+0; lift[n]=$cl+0; drag[n]=$cd+0
}
END {
    if(bad || n<2 || t[n]<end-0.021) { print "Invalid or incomplete force history"; exit 1 }
    printf "force_samples=%d final_time=%.8g\n",n,t[n]
    if(end<120) { print "frequency_status=not_evaluated_smoke"; exit }
    for(i=1;i<=n;i++) if(t[i]>=60) {
        if(!m) {first=i; lo=hi=lift[i]}
        m++; s+=lift[i]; d+=drag[i]; if(lift[i]<lo)lo=lift[i]; if(lift[i]>hi)hi=lift[i]
    }
    if(m<2 || hi-lo<0.01) {print "frequency_status=inconclusive_amplitude"; exit}
    avg=s/m
    for(i=first+1;i<=n;i++) if(lift[i-1]<avg && lift[i]>=avg) {
        z=t[i-1]+(avg-lift[i-1])*(t[i]-t[i-1])/(lift[i]-lift[i-1])
        if(k) {period=z-prev; if(k==1 || period<minp)minp=period; if(period>maxp)maxp=period; total+=period}
        prev=z; k++
    }
    printf "mean_Cd_sampled=%.8g lift_peak_to_peak=%.8g settled_candidate_cycles=%d\n",d/m,hi-lo,(k>0?k-1:0)
    if(k<9 || total<=0) {print "frequency_status=inconclusive_cycles"; exit}
    freq=(k-1)/total; st=freq*0.1/0.1
    printf "frequency_Hz=%.8g Strouhal=%.8g period_spread_fraction=%.8g\n",freq,st,(maxp-minp)/ (total/(k-1))
    if((maxp-minp)/(total/(k-1))>0.1) print "frequency_status=inconclusive_period_variation"
    else if(st>=0.15 && st<=0.18) print "frequency_status=screening_pass"
    else print "frequency_status=outside_screening_band"
}
