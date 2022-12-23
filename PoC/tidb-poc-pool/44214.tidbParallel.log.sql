select  
  subq_0.c1 as c0
from 
  (select  
        ref_1.student_id4 as c0, 
        (select student_id4 from students3)
           as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_2.student_id as c3, 
        ref_1.ttt as c4, 
        ref_0.student_id3 as c5
      from 
        students as ref_0
            inner join students3 as ref_1
              left join students as ref_2
              on (((ref_1.ttt LIKE
-- 2126925575
 ref_1.student_id4) 
                    or (ref_2.student_id3 is NULL)) 
                  or (ref_1.xxxxxxxx MOD
-- 1223650303
 ref_1.xxxxxxxx))
            on (ref_1.ttt &&
-- 1618240642
 (select xxxxxxxx from students3)
                  )
          right join students as ref_3
          on (ref_1.xxxxxxxx >=
-- 335322394
 ref_1.ttt)
      where ref_1.xxxxxxxx <
-- 1959367596
 ref_0.student_id) as subq_0
where VALUES
-- 322959500
(
    subq_0.c4) ^
-- 203706802
 case when subq_0.c5 *
-- 1134550627
 subq_0.c4 then subq_0.c4 else subq_0.c4 end
    