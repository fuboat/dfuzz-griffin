select  
  subq_0.c3 as c0, 
  19 as c1, 
  77 as c2, 
  subq_0.c3 as c3, 
  ref_0.ttt as c4, 
  subq_1.c0 as c5, 
  73 as c6
from 
  students3 as ref_0
      inner join (select  
            ref_2.student_id3 as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.student_id4 as c2, 
            ref_2.student_id as c3, 
            ref_1.ttt as c4
          from 
            students3 as ref_1
              right join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
          where (1=1)) as subq_0
      on (ref_0.student_id4 = subq_0.c0 )
    right join (select  
          ref_4.student_id4 as c0
        from 
          students as ref_3
            inner join students3 as ref_4
            on ((ref_3.student_id3 &&
-- 2114738097
 ref_3.student_id3) 
                or (ref_4.ttt >
-- 2114937732
 ref_4.xxxxxxxx))
        where ref_3.student_id is NULL) as subq_1
    on (subq_0.c4 >=
-- 1277849958
 subq_0.c1)
where case when ref_0.xxxxxxxx is not NULL then VALUES
-- 420544861
(
      ref_0.ttt) else VALUES
-- 420544861
(
      ref_0.ttt) end
     !=
-- 1365180540
 subq_0.c0