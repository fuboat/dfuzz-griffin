select  
  ref_0.ttt as c0
from 
  students3 as ref_0
    right join (select  
          ref_2.ttt as c0, 
          ref_2.student_id4 as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_1.student_id2 as c3, 
          ref_4.student_id2 as c4, 
          ref_4.student_id as c5, 
          ref_2.xxxxxxxx as c6, 
          ref_4.student_id as c7, 
          ref_4.student_id as c8
        from 
          students as ref_1
            left join students3 as ref_2
                inner join students as ref_3
                on (ref_3.student_id3 is NULL)
              left join students as ref_4
              on ((ref_3.student_id is NULL) 
                  or (ref_2.student_id4 <=
-- 776532036
 ref_2.xxxxxxxx))
            on ((1<>1))
        where ref_2.ttt <=
-- 434248626
 ref_2.xxxxxxxx) as subq_0
    on (coalesce(subq_0.c3,
          subq_0.c5) |
-- 29777560
 subq_0.c2)
where coalesce(subq_0.c3,
    AES_DECRYPT
-- 279121308
(
      subq_0.c5,
      VALUES
-- 893920964
(
        subq_0.c0))) is NULL