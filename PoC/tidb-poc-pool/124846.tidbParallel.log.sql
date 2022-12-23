select  
  ref_0.student_id4 as c0
from 
  students3 as ref_0
      inner join students3 as ref_1
          left join (select  
                ref_2.ttt as c0, 
                ref_2.student_id4 as c1, 
                ref_2.ttt as c2, 
                ref_2.ttt as c3, 
                ref_2.xxxxxxxx as c4
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx is not NULL) as subq_0
          on (((((1<>1)) 
                  or ((subq_0.c1 AND
-- 31308902
 ref_1.xxxxxxxx) 
                    and (EXISTS (
                      select  
                          ref_1.ttt as c0, 
                          16 as c1, 
                          (select student_id4 from students3)
                             as c2, 
                          94 as c3, 
                          ref_3.ttt as c4, 
                          ref_1.ttt as c5, 
                          ref_1.student_id4 as c6, 
                          subq_0.c4 as c7, 
                          ref_1.ttt as c8
                        from 
                          students3 as ref_3
                        where ref_3.xxxxxxxx =
-- 337739299
 null)))) 
                or ((1<>1))) 
              and (ref_1.student_id4 <=
-- 776532036
 (select xxxxxxxx from students3)
                  ))
        inner join students3 as ref_4
          inner join students as ref_5
          on (ref_5.student_id3 =
-- 1389867269
 ref_4.xxxxxxxx)
        on (ref_5.student_id is not NULL)
      on (ref_0.student_id4 = ref_1.student_id4 )
    inner join (select  
          ref_6.ttt as c0, 
          ref_6.student_id4 as c1
        from 
          students3 as ref_6
        where ref_6.ttt is NULL) as subq_1
    on (subq_0.c4 !=
-- 2145174067
 VALUES
-- 311524657
(
          ref_4.xxxxxxxx))
where ref_5.student_id =
-- 719346228
 subq_0.c0