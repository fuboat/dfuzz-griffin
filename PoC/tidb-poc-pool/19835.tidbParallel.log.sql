select  
  subq_0.c4 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_1.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_3.student_id as c1, 
                  ref_3.student_id as c2, 
                  ref_1.student_id3 as c3, 
                  ref_1.student_id as c4, 
                  ref_2.xxxxxxxx as c5, 
                  ref_1.student_id2 as c6, 
                  ref_1.student_id as c7, 
                  93 as c8, 
                  ref_2.xxxxxxxx as c9
                from 
                  students as ref_3
                where (ref_2.ttt ^
-- 452456682
 ref_3.student_id) 
                  or ((1=1))) then (select ttt from students3)
               else (select ttt from students3)
               end
             as c2, 
          ref_2.student_id4 as c3, 
          ref_1.student_id2 as c4
        from 
          students as ref_0
            inner join students as ref_1
              left join students3 as ref_2
              on (ref_1.student_id3 <
-- 243268139
 ref_2.ttt)
            on (ref_0.student_id2 = ref_2.student_id4 )
        where ref_2.xxxxxxxx <>
-- 387451659
 16) as subq_0
    right join (select  
          ref_4.ttt as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_4.ttt as c2, 
          ref_4.ttt as c3, 
          ref_4.xxxxxxxx as c4, 
          ref_4.xxxxxxxx as c5, 
          ref_4.ttt as c6
        from 
          students3 as ref_4
        where ref_4.student_id4 <
-- 243268139
 ref_4.ttt) as subq_1
    on (subq_1.c6 is NULL)
where VALUES
-- 1612071710
(
    subq_1.c0) <=
-- 707900973
 subq_0.c0