select  
  (select student_id from students)
     as c0
from 
  students as ref_0
        left join students3 as ref_1
        on (ref_1.ttt |
-- 138945954
 ref_1.ttt)
      inner join students3 as ref_2
        right join students as ref_3
          right join students3 as ref_4
            inner join students as ref_5
            on ((select xxxxxxxx from students3)
                   <
-- 1763838961
 ref_5.student_id2)
          on (ref_4.ttt %
-- 669065093
 ref_4.ttt)
        on (EXISTS (
            select  
                ref_5.student_id2 as c0, 
                ref_3.student_id as c1
              from 
                students as ref_6
              where (1<>1)))
      on (ref_0.student_id3 = ref_4.student_id4 )
    inner join (select  
          ref_7.xxxxxxxx as c0, 
          ref_7.ttt as c1, 
          ref_7.student_id4 as c2
        from 
          students3 as ref_7
        where ref_7.xxxxxxxx >
-- 1090726660
 ref_7.ttt) as subq_0
    on (ref_2.student_id4 is NULL)
where VALUES
-- 765654974
(
    ref_1.ttt) ||
-- 405645122
 ref_4.ttt