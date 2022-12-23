select  
  ref_0.student_id3 as c0, 
  nullif(ref_1.student_id3,
    ref_0.student_id2) as c1
from 
  students as ref_0
      right join students as ref_1
      on (((1=1)) 
          or ((select xxxxxxxx from students3)
               *
-- 468358023
 (select ttt from students3)
              ))
    inner join (select  
            ref_2.xxxxxxxx as c0, 
            1 as c1, 
            ref_2.xxxxxxxx as c2
          from 
            students3 as ref_2
          where EXISTS (
            select  
                ref_3.student_id3 as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id3 as c3, 
                ref_2.ttt as c4, 
                ref_2.ttt as c5, 
                ref_2.student_id4 as c6
              from 
                students as ref_3
              where ref_2.student_id4 is not NULL)) as subq_0
      right join students as ref_4
      on (ref_4.student_id3 <=
-- 431212037
 subq_0.c0)
    on (ref_1.student_id = ref_4.student_id )
where coalesce(JSON_EXTRACT
-- 2146285188
(
      SUBDATE
-- 725781645
(
        ref_0.student_id2,
        null),
      (select ttt from students3)
        ),
    (select ttt from students3)
      ) LIKE
-- 1065261921
 VALUES
-- 1897061151
(
    ref_4.student_id3)