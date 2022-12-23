select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_2.student_id4 as c0
      from 
        students3 as ref_0
            inner join students3 as ref_1
              left join students3 as ref_2
              on ((select student_id3 from students)
                     is NULL)
            on (ref_1.ttt =
-- 1984459928
 ref_1.ttt)
          inner join students3 as ref_3
          on ((ref_2.ttt ||
-- 1683955381
 ref_1.ttt) 
              or (ref_1.xxxxxxxx >
-- 560130791
 ref_2.ttt))
      where (ref_2.xxxxxxxx %
-- 384810947
 ref_3.ttt) 
        and (EXISTS (
          select  
              ref_1.student_id4 as c0, 
              ref_1.student_id4 as c1, 
              ref_0.student_id4 as c2, 
              ref_3.xxxxxxxx as c3, 
              29 as c4, 
              ref_2.xxxxxxxx as c5, 
              ref_0.xxxxxxxx as c6, 
              ref_0.ttt as c7, 
              ref_2.student_id4 as c8, 
              ref_3.xxxxxxxx as c9, 
              ref_1.xxxxxxxx as c10, 
              ref_0.ttt as c11, 
              ref_0.ttt as c12, 
              ref_2.student_id4 as c13, 
              ref_0.ttt as c14, 
              ref_3.xxxxxxxx as c15, 
              ref_3.xxxxxxxx as c16, 
              ref_0.student_id4 as c17, 
              ref_4.student_id4 as c18
            from 
              students3 as ref_4
            where ((ref_4.ttt ^
-- 1351049773
 ref_4.student_id4) 
                or (ref_1.ttt is not NULL)) 
              and (EXISTS (
                select  
                    ref_1.student_id4 as c0, 
                    ref_4.ttt as c1
                  from 
                    students3 as ref_5
                  where ref_1.student_id4 MOD
-- 815859315
 ref_2.student_id4))))) as subq_0
where VALUES
-- 944090200
(
    subq_0.c0) %
-- 1021918746
 subq_0.c0