select  
  ref_3.student_id2 as c0, 
  ref_2.student_id3 as c1, 
  ref_2.student_id as c2, 
  subq_0.c1 as c3, 
  ref_0.student_id3 as c4
from 
  students as ref_0
    right join (select  
            79 as c0, 
            ref_1.ttt as c1
          from 
            students3 as ref_1
          where (ref_1.xxxxxxxx !=
-- 1856130939
 ref_1.ttt) 
            or (ref_1.student_id4 AND
-- 1062158823
 ref_1.ttt)) as subq_0
      inner join students as ref_2
        inner join students as ref_3
        on (ref_3.student_id %
-- 466805858
 ref_3.student_id)
      on (subq_0.c1 %
-- 1735477699
 subq_0.c1)
    on (nullif(null,
          null) ^
-- 65934396
 coalesce(case when ref_2.student_id2 XOR
-- 716256340
 ref_2.student_id3 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          (select xxxxxxxx from students3)
            ))
where ((ref_2.student_id <>
-- 2059509848
 ref_0.student_id) 
    and (case when ref_2.student_id3 *
-- 556202568
 ref_2.student_id then null else null end
         LIKE
-- 1768580150
 ref_0.student_id)) 
  or (nullif(VALUES
-- 578791138
(
        ref_0.student_id2),
      (select xxxxxxxx from students3)
        ) !=
-- 1856130939
 subq_0.c1)