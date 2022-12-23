select  
  subq_0.c6 as c0, 
  subq_0.c11 as c1, 
  subq_0.c9 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  subq_0.c12 as c5, 
  subq_0.c1 as c6, 
  case when subq_0.c8 is NULL then subq_0.c13 else subq_0.c13 end
     as c7, 
  subq_0.c10 as c8, 
  subq_0.c10 as c9, 
  subq_0.c14 as c10, 
  (select student_id4 from students3)
     as c11, 
  subq_0.c2 as c12, 
  subq_0.c9 as c13, 
  subq_0.c14 as c14, 
  subq_0.c5 as c15, 
  subq_0.c0 as c16, 
  subq_0.c10 as c17
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_4.student_id as c1, 
        39 as c2, 
        ref_0.student_id as c3, 
        ref_0.student_id2 as c4, 
        ref_1.student_id2 as c5, 
        ref_2.student_id as c6, 
        ref_1.student_id2 as c7, 
        ref_1.student_id2 as c8, 
        ref_4.student_id3 as c9, 
        ref_4.student_id3 as c10, 
        ref_1.student_id3 as c11, 
        ref_4.student_id2 as c12, 
        ref_5.student_id3 as c13, 
        VALUES
-- 1976594918
(
          ref_3.xxxxxxxx) as c14
      from 
        students as ref_0
              inner join students as ref_1
              on ((select xxxxxxxx from students3)
                     <=
-- 207805037
 (select ttt from students3)
                    )
            right join students as ref_2
              inner join students3 as ref_3
                left join students as ref_4
                on ((ref_4.student_id2 >
-- 951238812
 ref_3.ttt) 
                    or (ref_3.ttt ||
-- 87184889
 ref_3.xxxxxxxx))
              on (ref_3.ttt &
-- 1103162496
 ref_3.xxxxxxxx)
            on (ref_3.ttt >=
-- 2123100731
 ref_1.student_id)
          right join students as ref_5
          on (ref_4.student_id3 LIKE
-- 1786055776
 ref_3.xxxxxxxx)
      where ref_5.student_id2 <
-- 941353885
 ref_3.student_id4) as subq_0
where (null /
-- 1372914363
 subq_0.c14) 
  or (subq_0.c11 is NULL)