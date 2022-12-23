select  
  subq_0.c0 as c0, 
  ref_2.student_id3 as c1, 
  ref_2.student_id as c2
from 
  students as ref_0
        left join students3 as ref_1
          left join students as ref_2
          on (((1=1)) 
              or (ref_2.student_id3 is NULL))
        on (ref_0.student_id3 XOR
-- 1093637714
 ref_1.xxxxxxxx)
      inner join (select  
            ref_3.student_id4 as c0, 
            ref_3.student_id4 as c1, 
            56 as c2, 
            ref_3.ttt as c3, 
            ref_3.ttt as c4, 
            ref_3.xxxxxxxx as c5
          from 
            students3 as ref_3
          where (ref_3.student_id4 <
-- 2053749517
 ref_3.student_id4) 
            or (31 <
-- 1374967925
 ref_3.ttt)) as subq_0
      on (subq_0.c4 >=
-- 646171488
 VALUES
-- 1555368808
(
            ref_2.student_id3))
    right join (select  
          ref_4.ttt as c0, 
          ref_6.student_id2 as c1, 
          ref_5.ttt as c2, 
          ref_5.ttt as c3, 
          ref_4.student_id4 as c4, 
          ref_6.student_id2 as c5
        from 
          students3 as ref_4
            left join students3 as ref_5
              inner join students as ref_6
              on ((((1<>1)) 
                    or ((ref_5.xxxxxxxx <
-- 1880889181
 25) 
                      or (ref_5.ttt ^
-- 992896776
 null))) 
                  and (81 LIKE
-- 396387899
 ref_5.student_id4))
            on (ref_6.student_id3 |
-- 710308643
 ref_6.student_id)
        where EXISTS (
          select  
              ref_7.xxxxxxxx as c0, 
              ref_7.student_id4 as c1, 
              ref_5.xxxxxxxx as c2, 
              ref_7.ttt as c3, 
              ref_5.ttt as c4, 
              ref_7.student_id4 as c5
            from 
              students3 as ref_7
            where ((select student_id4 from students3)
                   is NULL) 
              or (ref_6.student_id2 OR
-- 1131206335
 ref_4.student_id4))) as subq_1
    on (ref_0.student_id3 &&
-- 547305418
 subq_0.c4)
where subq_1.c0 %
-- 893510179
 subq_0.c3