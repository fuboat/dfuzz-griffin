select  
  JSON_EXTRACT
-- 466183125
(
    (select xxxxxxxx from students3)
      ,
    (select xxxxxxxx from students3)
      ) as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2, 
  coalesce(subq_0.c3,
    subq_0.c0) as c3
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.student_id3 as c1, 
        ref_4.ttt as c2, 
        53 as c3
      from 
        students3 as ref_0
            right join students as ref_1
                left join students3 as ref_2
                on (ref_2.xxxxxxxx *
-- 283822651
 ref_2.xxxxxxxx)
              left join students3 as ref_3
              on (ref_2.xxxxxxxx AND
-- 2063987369
 ref_3.ttt)
            on (ref_0.student_id4 = ref_2.student_id4 )
          left join students3 as ref_4
            right join students as ref_5
            on (EXISTS (
                select  
                    ref_6.xxxxxxxx as c0, 
                    ref_6.xxxxxxxx as c1, 
                    ref_6.ttt as c2, 
                    ref_5.student_id3 as c3
                  from 
                    students3 as ref_6
                  where (1=1)))
          on (((((1<>1)) 
                  or (ref_5.student_id3 =
-- 87874492
 null)) 
                and ((ref_4.student_id4 is not NULL) 
                  or (null ||
-- 1963871372
 ref_0.ttt))) 
              or ((ref_2.ttt &
-- 160391202
 ref_4.xxxxxxxx) 
                or (70 MOD
-- 1545658208
 ref_0.ttt)))
      where ref_0.ttt is NULL) as subq_0
where (case when (select xxxxxxxx from students3)
           %
-- 1394755390
 subq_0.c2 then null else null end
       !=
-- 23023223
 VALUES
-- 946899008
(
      subq_0.c2)) 
  or ((subq_0.c1 &
-- 478003884
 null) 
    and (subq_0.c1 %
-- 474587683
 subq_0.c2))