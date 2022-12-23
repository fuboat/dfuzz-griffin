select  
  subq_0.c5 as c0, 
  subq_0.c3 as c1, 
  subq_0.c3 as c2, 
  left
-- 305385907
(
    subq_0.c5,
    subq_0.c0) as c3, 
  subq_0.c3 as c4
from 
  (select  
        ref_3.student_id2 as c0, 
        VALUES
-- 103827878
(
          ref_0.ttt) as c1, 
        ref_3.student_id as c2, 
        nullif(ref_1.student_id2,
          6) as c3, 
        ref_1.student_id2 as c4, 
        coalesce(ref_1.student_id3,
          ref_3.student_id2) as c5
      from 
        students3 as ref_0
          inner join students as ref_1
              left join students as ref_2
              on ((select ttt from students3)
                     %
-- 608413784
 (select xxxxxxxx from students3)
                    )
            right join students as ref_3
            on (ref_1.student_id3 OR
-- 1369356620
 null)
          on (ref_0.xxxxxxxx <>
-- 1295166342
 ref_0.xxxxxxxx)
      where ((EXISTS (
            select  
                ref_1.student_id3 as c0, 
                ref_3.student_id3 as c1, 
                ref_0.ttt as c2, 
                (select ttt from students3)
                   as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_4.xxxxxxxx as c5, 
                ref_1.student_id as c6, 
                ref_3.student_id2 as c7
              from 
                students3 as ref_4
              where ((1=1)) 
                and (97 |
-- 1985433483
 ref_0.ttt))) 
          or (ref_0.student_id4 is NULL)) 
        and (37 LIKE
-- 655495367
 ref_0.xxxxxxxx)) as subq_0
where (6 /
-- 1875335928
 case when subq_0.c2 is NULL then null else null end
      ) 
  or ((case when ((1<>1)) 
          or ((1=1)) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         AND
-- 1186090428
 subq_0.c2) 
    or ((subq_0.c0 /
-- 1875335928
 (select xxxxxxxx from students3)
          ) 
      or (subq_0.c1 =
-- 1065311705
 case when ((select xxxxxxxx from students3)
                 &
-- 2040651434
 null) 
            and (subq_0.c0 <
-- 1544617505
 (select ttt from students3)
                ) then (select ttt from students3)
             else (select ttt from students3)
             end
          )))