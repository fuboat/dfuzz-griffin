select  
  ref_6.student_id3 as c0, 
  case when ref_8.ttt is not NULL then 45 else 45 end
     as c1
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id as c5, 
            (select student_id2 from students)
               as c6, 
            ref_0.student_id3 as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id2 as c9, 
            ref_0.student_id as c10, 
            ref_0.student_id as c11, 
            ref_0.student_id3 as c12, 
            ref_0.student_id3 as c13
          from 
            students as ref_0
          where null *
-- 1771747454
 null) as subq_0
      right join (select  
            ref_1.student_id as c0, 
            ref_1.student_id as c1, 
            (select student_id4 from students3)
               as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id as c5, 
            ref_1.student_id as c6
          from 
            students as ref_1
          where EXISTS (
            select  
                ref_2.student_id4 as c0
              from 
                students3 as ref_2
              where (((1<>1)) 
                  or (((ref_2.xxxxxxxx MOD
-- 1225581962
 ref_2.xxxxxxxx) 
                      and (EXISTS (
                        select  
                            ref_2.ttt as c0, 
                            ref_2.xxxxxxxx as c1, 
                            ref_1.student_id3 as c2, 
                            (select student_id from students)
                               as c3, 
                            ref_2.student_id4 as c4, 
                            (select student_id4 from students3)
                               as c5, 
                            ref_2.student_id4 as c6, 
                            ref_3.ttt as c7, 
                            ref_2.ttt as c8, 
                            (select student_id4 from students3)
                               as c9, 
                            ref_1.student_id2 as c10, 
                            93 as c11, 
                            ref_2.xxxxxxxx as c12, 
                            ref_1.student_id3 as c13
                          from 
                            students3 as ref_3
                          where ref_3.ttt <>
-- 1181009749
 null))) 
                    or (EXISTS (
                      select  
                          ref_1.student_id3 as c0, 
                          ref_1.student_id2 as c1, 
                          16 as c2, 
                          ref_1.student_id2 as c3, 
                          ref_2.ttt as c4, 
                          51 as c5, 
                          ref_1.student_id as c6, 
                          ref_2.xxxxxxxx as c7, 
                          (select student_id from students)
                             as c8, 
                          ref_2.ttt as c9, 
                          ref_2.xxxxxxxx as c10, 
                          ref_1.student_id as c11, 
                          ref_2.ttt as c12
                        from 
                          students3 as ref_4
                        where ref_2.student_id4 |
-- 1029979867
 ref_4.xxxxxxxx)))) 
                and (ref_1.student_id2 =
-- 1343072975
 ref_2.xxxxxxxx))) as subq_1
      on (((select xxxxxxxx from students3)
               <=
-- 1617368246
 (select xxxxxxxx from students3)
              ) 
          and ((select ttt from students3)
               =
-- 1557597163
 subq_0.c1))
    inner join students3 as ref_5
        left join students as ref_6
        on ((ref_5.ttt >=
-- 1857268909
 ref_5.xxxxxxxx) 
            and (ref_5.student_id4 &&
-- 2088510640
 ref_6.student_id2))
      left join (select  
              90 as c0, 
              ref_7.student_id4 as c1, 
              ref_7.ttt as c2, 
              ref_7.xxxxxxxx as c3, 
              ref_7.student_id4 as c4, 
              ref_7.ttt as c5, 
              ref_7.ttt as c6, 
              ref_7.xxxxxxxx as c7, 
              ref_7.ttt as c8, 
              ref_7.xxxxxxxx as c9
            from 
              students3 as ref_7
            where ref_7.ttt =
-- 1406400619
 ref_7.xxxxxxxx) as subq_2
        inner join students3 as ref_8
        on (subq_2.c2 XOR
-- 651892188
 subq_2.c1)
      on (ref_8.ttt is not NULL)
    on ((subq_0.c7 MOD
-- 1826652348
 VALUES
-- 1372234728
(
            subq_2.c5)) 
        or (subq_0.c7 ||
-- 263836750
 (select ttt from students3)
            ))
where (subq_0.c4 |
-- 1522597843
 ref_8.ttt) 
  or (ref_5.ttt is NULL)