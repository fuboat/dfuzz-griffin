select  
  case when ref_0.student_id4 !=
-- 1431016449
 subq_0.c1 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  ref_3.xxxxxxxx as c4
from 
  students3 as ref_0
      left join students as ref_1
      on (ref_0.student_id4 = ref_1.student_id )
    inner join students3 as ref_2
        inner join students3 as ref_3
        on ((ref_3.student_id4 is NULL) 
            or (((((1<>1)) 
                  or (ref_2.ttt |
-- 1538545323
 ref_2.xxxxxxxx)) 
                or (ref_3.ttt <
-- 1653567869
 ref_3.ttt)) 
              or (ref_2.xxxxxxxx <=
-- 1284614710
 ref_2.student_id4)))
      left join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.xxxxxxxx as c1
          from 
            students3 as ref_4
          where ref_4.ttt LIKE
-- 1429696174
 ref_4.student_id4) as subq_0
      on (ref_3.xxxxxxxx ||
-- 1070058320
 subq_0.c0)
    on (ref_0.ttt is not NULL)
where ((select xxxxxxxx from students3)
       ^
-- 1117667944
 VALUES
-- 1424722137
(
      ref_3.student_id4)) 
  or (ref_3.ttt <=
-- 1498664542
 ref_1.student_id3)