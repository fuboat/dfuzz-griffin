select  
  ref_3.student_id as c0, 
  ref_3.student_id2 as c1, 
  case when (ref_4.ttt <
-- 1099994413
 ref_4.ttt) 
      or (coalesce(ref_4.ttt,
          ref_4.ttt) LIKE
-- 1546274890
 subq_0.c2) then subq_1.c3 else subq_1.c3 end
     as c2, 
  ref_0.student_id2 as c3, 
  ref_4.xxxxxxxx as c4, 
  ref_4.xxxxxxxx as c5
from 
  students as ref_0
    inner join (select  
            ref_1.student_id2 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_1.student_id3 as c2
          from 
            students as ref_1
          where ref_1.student_id =
-- 672406711
 (select xxxxxxxx from students3)
              ) as subq_0
      left join (select  
                ref_2.student_id2 as c0, 
                ref_2.student_id3 as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id3 as c3, 
                ref_2.student_id3 as c4, 
                ref_2.student_id2 as c5, 
                ref_2.student_id as c6
              from 
                students as ref_2
              where ref_2.student_id3 is not NULL) as subq_1
          right join students as ref_3
          on ((1<>1))
        right join students3 as ref_4
        on (ref_4.xxxxxxxx &
-- 884296028
 subq_1.c5)
      on (((ref_4.xxxxxxxx OR
-- 1005742111
 ref_4.ttt) 
            or ((1=1))) 
          or (subq_0.c2 &
-- 862015452
 89))
    on ((ref_4.xxxxxxxx AND
-- 25858471
 ref_4.student_id4) 
        and (VALUES
-- 2094453987
(
            ref_4.xxxxxxxx) >=
-- 94509689
 subq_0.c2))
where subq_0.c2 %
-- 1727679954
 ref_4.xxxxxxxx