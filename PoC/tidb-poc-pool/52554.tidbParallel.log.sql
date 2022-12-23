select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_1.student_id4 as c1, 
        ref_1.xxxxxxxx as c2
      from 
        students as ref_0
                  inner join students3 as ref_1
                  on (ref_1.xxxxxxxx <
-- 740759355
 ref_0.student_id2)
                inner join students3 as ref_2
                on ((ref_1.ttt %
-- 1369133069
 ref_2.ttt) 
                    and ((ref_2.ttt ^
-- 1943003493
 ref_2.ttt) 
                      or (ref_2.xxxxxxxx =
-- 195740084
 ref_2.xxxxxxxx)))
              inner join students3 as ref_3
              on (ref_0.student_id = ref_3.student_id4 )
            inner join students3 as ref_4
              left join students3 as ref_5
              on ((ref_4.student_id4 OR
-- 318561886
 ref_4.student_id4) 
                  and (ref_5.xxxxxxxx |
-- 435889744
 ref_5.ttt))
            on (ref_2.ttt MOD
-- 1081174232
 ref_1.xxxxxxxx)
          left join students3 as ref_6
          on (ref_6.ttt =
-- 1057467587
 ref_0.student_id)
      where ((1=1)) 
        and (ref_3.xxxxxxxx >
-- 246247255
 ref_4.student_id4)) as subq_0
where nullif(nullif(coalesce(case when null !=
-- 1957747793
 subq_0.c1 then SECOND
-- 394062426
(
            null) else SECOND
-- 394062426
(
            null) end
          ,
        (select ttt from students3)
          ),
      null),
    nullif((select ttt from students3)
        ,
      VALUES
-- 30817357
(
        subq_0.c2))) !=
-- 1957747793
 subq_0.c0