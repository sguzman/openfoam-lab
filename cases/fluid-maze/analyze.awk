function number(x) {return x ~ /^[-+]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][-+]?[0-9]+)?$/}
function abs(x) {return x<0?-x:x}
FNR==1 {file++}
NF==0 || $1 ~ /^#/ {next}
{
    if(!number($1)||!number($NF)|| (n[file] && $1+0<=last[file])) {bad=1; next}
    n[file]++; i=n[file]; last[file]=$1+0
    t[file,i]=$1+0; val[file,i]=$NF+0
}
END {
    for(f=1;f<=4;f++) if(!n[f] || abs(last[f]-end)>1e-5 || n[f]!=n[1]) bad=1
    if(bad) {print "Invalid or incomplete surface history"; exit 1}
    for(i=1;i<=n[1];i++) {
        for(f=2;f<=4;f++) if(abs(t[f,i]-t[1,i])>1e-5) bad=1
        qin=-val[1,i]; qout=val[2,i]
        if(abs(qin-0.0001)>0.0000005) bad=1
        err=abs(qin-qout)/0.0001
        if(err>maxerr) maxerr=err
    }
    printf "samples=%d final_time=%.8g max_relative_flux_imbalance=%.8g\n",n[1],last[1],maxerr
    printf "final_inlet_flow_m3_s=%.8g final_outlet_flow_m3_s=%.8g final_kinematic_pressure_drop=%.8g\n",-val[1,n[1]],val[2,n[1]],val[3,n[1]]-val[4,n[1]]
    if(bad || maxerr>0.005) {print "flow_balance=fail"; exit 1}
    print "flow_balance=pass"
}
