select  
  subq_0.c4 as c0, 
  subq_0.c1 as c1, 
  case when EXISTS (
      select  
          ref_6.xxxxxxxx as c0, 
          subq_0.c0 as c1, 
          ref_6.student_id4 as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_6.ttt as c4
        from 
          students3 as ref_6
            inner join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id2 = ref_8.student_id )
            on (subq_0.c4 >
-- 213801961
 subq_0.c3)
        where (subq_0.c4 is not NULL) 
          or (ref_8.student_id3 &&
-- 221558440
 ref_6.ttt)) then (select student_id from students)
       else (select student_id from students)
       end
     as c2
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_4.student_id4 as c2, 
        ref_2.student_id3 as c3, 
        ref_4.xxxxxxxx as c4
      from 
        students3 as ref_0
          inner join students3 as ref_1
              left join students as ref_2
              on (((select xxxxxxxx from students3)
                       >=
-- 767066249
 ref_2.student_id3) 
                  or (ref_1.student_id4 is NULL))
            right join students3 as ref_3
              right join students3 as ref_4
                inner join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              on (ref_4.ttt OR
-- 1243439214
 ref_5.student_id3)
            on (ref_4.ttt &
-- 610515434
 ref_5.student_id)
          on (ref_0.student_id4 is NULL)
      where ref_1.xxxxxxxx AND
-- 1387036159
 ref_3.xxxxxxxx) as subq_0
where subq_0.c2 *
-- 150122846
 case when (subq_0.c1 >=
-- 767066249
 subq_0.c3) 
      or (subq_0.c4 is not NULL) then VALUES
-- 30817357
(
      subq_0.c0) else VALUES
-- 30817357
(
      subq_0.c0) end
    