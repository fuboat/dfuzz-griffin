select  
  subq_0.c2 as c0
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_3.student_id3 as c1, 
        nullif((select ttt from students3)
            ,
          ref_2.ttt) as c2
      from 
        students as ref_0
          right join students as ref_1
              right join students3 as ref_2
              on ((1=1))
            inner join students as ref_3
              right join students as ref_4
              on ((select xxxxxxxx from students3)
                     XOR
-- 933633334
 (select xxxxxxxx from students3)
                    )
            on (ref_2.ttt XOR
-- 846238380
 ref_2.xxxxxxxx)
          on ((EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_1.student_id as c1, 
                    ref_1.student_id2 as c2, 
                    ref_3.student_id2 as c3, 
                    ref_3.student_id as c4, 
                    ref_0.student_id3 as c5, 
                    ref_5.ttt as c6, 
                    ref_1.student_id as c7, 
                    ref_5.student_id4 as c8
                  from 
                    students3 as ref_5
                  where ref_5.ttt AND
-- 1561367670
 ref_5.xxxxxxxx)) 
              or ((ref_2.ttt !=
-- 1093110469
 ref_2.ttt) 
                or (ref_2.ttt XOR
-- 1121513477
 ref_2.ttt)))
      where VALUES
-- 1006865007
(
          ref_4.student_id) >=
-- 956292373
 ref_2.xxxxxxxx) as subq_0
where nullif(null,
    coalesce(case when (subq_0.c0 MOD
-- 1881574764
 (select ttt from students3)
              ) 
          and (subq_0.c1 =
-- 1811522041
 (select xxxxxxxx from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      null)) ||
-- 1136093119
 subq_0.c1