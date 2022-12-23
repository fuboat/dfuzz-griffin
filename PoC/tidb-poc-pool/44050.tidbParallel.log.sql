select  
  subq_0.c0 as c0
from 
  (select  
        nullif(ref_5.student_id3,
          ref_3.student_id) as c0
      from 
        students3 as ref_0
            right join students3 as ref_1
                inner join students3 as ref_2
                on (ref_2.ttt MOD
-- 12260289
 ref_2.ttt)
              left join students as ref_3
              on (((ref_2.ttt |
-- 1388391521
 ref_1.ttt) 
                    or (ref_1.student_id4 <>
-- 2025187190
 ref_1.xxxxxxxx)) 
                  or ((ref_1.xxxxxxxx is NULL) 
                    or (ref_2.ttt =
-- 1295166342
 ref_2.xxxxxxxx)))
            on ((ref_2.ttt *
-- 352406219
 ref_0.ttt) 
                and (EXISTS (
                  select  
                      ref_2.student_id4 as c0
                    from 
                      students3 as ref_4
                    where (1<>1))))
          inner join students as ref_5
          on (ref_2.ttt is NULL)
      where ref_1.student_id4 <>
-- 2025187190
 ref_2.xxxxxxxx) as subq_0
where (((((select xxxxxxxx from students3)
             &&
-- 822890675
 VALUES
-- 893920964
(
            subq_0.c0)) 
        or (null |
-- 126401947
 subq_0.c0)) 
      and ((select xxxxxxxx from students3)
           |
-- 1859031536
 case when subq_0.c0 is NULL then null else null end
          )) 
    and (case when SUBDATE
-- 1107713080
(
            (select xxxxxxxx from students3)
              ,
            (select ttt from students3)
              ) is NULL then subq_0.c0 else subq_0.c0 end
         is NULL)) 
  and ((subq_0.c0 is NULL) 
    or ((select ttt from students3)
         >
-- 1046741222
 case when ((null XOR
-- 1376035217
 (select ttt from students3)
                ) 
            or (subq_0.c0 >=
-- 255789528
 (select xxxxxxxx from students3)
                )) 
          and ((1=1)) then coalesce(null,
          null) else coalesce(null,
          null) end
        ))