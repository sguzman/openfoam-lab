# Uniform-volume mesh; volume-weighted phase fraction from interFoam log.
function num(x) { return x ~ /^[-+]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][-+]?[0-9]+)?$/ }
function abs(x) {return x<0?-x:x}
/Courant Number mean:/ {
    for(i=1;i<NF;i++) if($i=="max:") {
        v=$(i+1); if(!num(v)) bad=1; v+=0
        if($0 ~ /Interface Courant/) {na++; if(v>maxa)maxa=v}
        else {nc++; if(v>maxc)maxc=v}
    }
}
/volume fraction/ && /Min\(alpha.water\)/ && /Max\(alpha.water\)/ {
    n=split($0,parts,"=")
    if(n!=4) {bad=1; next}
    for(j=2;j<=4;j++) {
        s=parts[j]; sub(/^[ \t]+/,"",s); split(s,fields,/[ \t]+/); vals[j]=fields[1]
        if(!num(vals[j])) bad=1
    }
    frac=vals[2]+0; lo=vals[3]+0; hi=vals[4]+0; count++
    if(count==1 || lo<amin)amin=lo
    if(count==1 || hi>amax)amax=hi
    drift=abs(frac-expected)/expected
    if(drift>maxdrift)maxdrift=drift
}
END {
    printf "phase_samples=%d courant_samples=%d interface_courant_samples=%d\n",count,nc,na
    printf "initial_water_volume_m3=0.00045 final_water_volume_m3=%.10g max_relative_volume_drift=%.8g\n",frac*0.0035625,maxdrift
    printf "alpha_min=%.8g alpha_max=%.8g max_Co=%.8g max_alpha_Co=%.8g\n",amin,amax,maxc,maxa
    if(bad || !count || !nc || !na || amin < -0.0001 || amax > 1.0001 || maxdrift>0.01 || maxc>0.6 || maxa>0.5) {print "water_screening=fail";exit 1}
    print "water_screening=pass"
}
