select  
  subq_1.c8 as c0, 
  (select student_id3 from students)
     as c1, 
  subq_1.c4 as c2, 
  24 as c3, 
  subq_1.c3 as c4, 
  subq_1.c6 as c5
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_2.student_id4 as c1, 
        ref_0.ttt as c2, 
        ref_2.student_id4 as c3, 
        ref_0.ttt as c4, 
        case when ref_1.ttt !=
-- 1804289383
 ref_2.ttt then ref_2.student_id4 else ref_2.student_id4 end
           as c5, 
        ref_2.ttt as c6, 
        subq_0.c0 as c7, 
        ref_1.student_id4 as c8, 
        95 as c9, 
        91 as c10, 
        coalesce(ref_0.ttt,
          ref_1.ttt) as c11
      from 
        students3 as ref_0
              right join students3 as ref_1
              on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
            left join students3 as ref_2
            on (ref_0.ttt = ref_2.ttt )
          left join (select  
                ref_3.student_id2 as c0, 
                ref_3.student_id3 as c1
              from 
                students as ref_3
              where ((ref_3.student_id2 is NULL) 
                  and ((ref_3.student_id2 is NULL) 
                    or ((select ttt from students3)
                         XOR
-- 1353436873
 (select ttt from students3)
                        ))) 
                and ((((null XOR
-- 941804289
 ref_3.student_id2) 
                      and (ref_3.student_id3 is NULL)) 
                    or ((select ttt from students3)
                         *
-- 378409503
 null)) 
                  or ((1<>1)))) as subq_0
          on ((ref_2.ttt /
-- 653468858
 null) 
              and ((ref_2.student_id4 &&
-- 221558440
 ref_0.ttt) 
                and (ref_0.ttt <>
-- 1642548899
 ref_1.ttt)))
      where ref_2.xxxxxxxx &
-- 855636226
 (select ttt from students3)
          ) as subq_1
where (subq_1.c11 is not NULL) 
  and ((coalesce((select xxxxxxxx from students3)
          ,
        case when subq_1.c10 =
-- 780821396
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) ||
-- 124666328
 VALUES
-- 883401305
(
        subq_1.c8)) 
    or (subq_1.c7 is NULL))