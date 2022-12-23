select  
  subq_0.c10 as c0, 
  72 as c1
from 
  students3 as ref_0
          inner join students as ref_1
          on (ref_0.student_id4 = ref_1.student_id )
        left join (select  
              ref_2.xxxxxxxx as c0, 
              ref_2.student_id4 as c1, 
              ref_2.student_id4 as c2, 
              ref_2.student_id4 as c3, 
              ref_2.ttt as c4, 
              ref_2.student_id4 as c5, 
              ref_2.student_id4 as c6, 
              ref_2.xxxxxxxx as c7, 
              (select ttt from students3)
                 as c8, 
              ref_2.ttt as c9, 
              ref_2.ttt as c10, 
              ref_2.student_id4 as c11, 
              ref_2.student_id4 as c12
            from 
              students3 as ref_2
            where ref_2.student_id4 OR
-- 527281209
 ref_2.student_id4) as subq_0
        on (ref_0.xxxxxxxx is NULL)
      inner join students3 as ref_3
      on ((1<>1))
    right join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.ttt as c1, 
          ref_5.ttt as c2, 
          ref_4.xxxxxxxx as c3, 
          ref_5.xxxxxxxx as c4, 
          ref_4.ttt as c5, 
          ref_5.student_id4 as c6, 
          ref_5.xxxxxxxx as c7, 
          (select student_id4 from students3)
             as c8, 
          ref_5.ttt as c9, 
          ref_4.student_id4 as c10, 
          ref_5.ttt as c11, 
          15 as c12
        from 
          students3 as ref_4
            left join students3 as ref_5
            on (ref_5.xxxxxxxx |
-- 1683955381
 ref_5.student_id4)
        where ref_4.student_id4 =
-- 130901632
 ref_4.ttt) as subq_1
    on (subq_1.c10 is not NULL)
where (subq_0.c0 *
-- 1312033081
 subq_0.c11) 
  or (BENCHMARK
-- 1154731157
(
      nullif(subq_1.c7,
        ref_0.xxxxxxxx),
      VALUES
-- 1774706704
(
        subq_1.c7)) %
-- 384810947
 case when ref_0.student_id4 is not NULL then 80 else 80 end
      )