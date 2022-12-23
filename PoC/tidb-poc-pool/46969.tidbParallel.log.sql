select  
  56 as c0, 
  subq_0.c13 as c1, 
  subq_0.c3 as c2, 
  subq_0.c4 as c3, 
  case when subq_0.c7 OR
-- 314760620
 subq_0.c12 then subq_0.c11 else subq_0.c11 end
     as c4
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_4.ttt as c1, 
        34 as c2, 
        ref_6.ttt as c3, 
        ref_5.xxxxxxxx as c4, 
        ref_5.student_id4 as c5, 
        16 as c6, 
        ref_4.ttt as c7, 
        ref_6.student_id4 as c8, 
        ref_6.student_id4 as c9, 
        ref_3.xxxxxxxx as c10, 
        ref_1.xxxxxxxx as c11, 
        ref_0.student_id3 as c12, 
        ref_5.student_id4 as c13
      from 
        students as ref_0
              left join students3 as ref_1
                inner join students3 as ref_2
                  right join students3 as ref_3
                  on ((1<>1))
                on (ref_3.student_id4 is not NULL)
              on (ref_3.student_id4 is not NULL)
            left join students3 as ref_4
            on (((null ^
-- 657994585
 ref_2.ttt) 
                  and ((1<>1))) 
                and (ref_4.xxxxxxxx LIKE
-- 1777080124
 ref_1.xxxxxxxx))
          right join students3 as ref_5
            inner join students3 as ref_6
            on (ref_5.student_id4 = ref_6.student_id4 )
          on ((1<>1))
      where (VALUES
-- 2084261667
(
            ref_6.student_id4) >
-- 1228015056
 ref_6.xxxxxxxx) 
        or ((EXISTS (
            select  
                ref_2.student_id4 as c0, 
                89 as c1, 
                (select student_id from students)
                   as c2, 
                ref_2.ttt as c3, 
                ref_3.student_id4 as c4, 
                ref_2.xxxxxxxx as c5
              from 
                students as ref_7
              where (select xxxxxxxx from students3)
                   is not NULL)) 
          and (ref_0.student_id is not NULL))) as subq_0
where subq_0.c6 AND
-- 373565109
 subq_0.c4