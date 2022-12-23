select  
  subq_0.c0 as c0
from 
  (select  
        ref_0.student_id as c0, 
        ref_3.student_id as c1, 
        ref_2.student_id4 as c2
      from 
        students as ref_0
            inner join students as ref_1
            on (null <
-- 1016966651
 ref_1.student_id2)
          right join students3 as ref_2
            inner join students as ref_3
            on ((1<>1))
          on (ref_0.student_id2 = ref_3.student_id )
      where (ref_0.student_id2 /
-- 305630965
 ref_2.ttt) 
        and (ref_3.student_id3 >=
-- 1603165248
 ref_1.student_id3)) as subq_0
where case when EXISTS (
      select  
          ref_5.student_id as c0, 
          subq_0.c2 as c1
        from 
          students3 as ref_4
            right join students as ref_5
            on (subq_0.c0 MOD
-- 248513445
 ref_4.ttt)
        where VALUES
-- 1829962668
(
            ref_4.ttt) LIKE
-- 633614796
 ref_4.xxxxxxxx) then subq_0.c2 else subq_0.c2 end
     is NULL