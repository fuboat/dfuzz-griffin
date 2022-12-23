select  
  subq_1.c8 as c0, 
  subq_2.c3 as c1, 
  subq_0.c1 as c2
from 
  students as ref_0
        inner join students as ref_1
        on ((9 LIKE
-- 494106348
 (select xxxxxxxx from students3)
                ) 
            or ((select xxxxxxxx from students3)
                 >
-- 2123100731
 ref_0.student_id))
      left join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id3 as c1, 
            ref_3.student_id as c2
          from 
            students3 as ref_2
              left join students as ref_3
              on (ref_2.xxxxxxxx >
-- 484784786
 ref_2.ttt)
          where ref_2.xxxxxxxx is NULL) as subq_0
      on (ref_0.student_id3 = subq_0.c0 )
    inner join students as ref_4
      inner join (select  
              ref_6.ttt as c0, 
              ref_6.ttt as c1, 
              ref_5.student_id4 as c2, 
              ref_5.ttt as c3, 
              ref_6.ttt as c4, 
              ref_6.student_id4 as c5, 
              ref_5.ttt as c6, 
              ref_5.xxxxxxxx as c7, 
              ref_6.ttt as c8
            from 
              students3 as ref_5
                inner join students3 as ref_6
                on (EXISTS (
                    select  
                        ref_6.student_id4 as c0, 
                        ref_6.xxxxxxxx as c1, 
                        ref_7.student_id3 as c2, 
                        70 as c3, 
                        ref_5.student_id4 as c4, 
                        ref_7.student_id3 as c5, 
                        ref_5.ttt as c6, 
                        ref_7.student_id as c7, 
                        47 as c8, 
                        ref_7.student_id3 as c9, 
                        ref_5.ttt as c10, 
                        ref_7.student_id3 as c11, 
                        ref_5.student_id4 as c12, 
                        ref_7.student_id as c13, 
                        ref_7.student_id as c14, 
                        ref_7.student_id3 as c15, 
                        ref_5.student_id4 as c16, 
                        ref_7.student_id as c17, 
                        ref_7.student_id2 as c18, 
                        (select student_id from students)
                           as c19, 
                        ref_6.xxxxxxxx as c20
                      from 
                        students as ref_7
                      where EXISTS (
                        select  
                            ref_6.student_id4 as c0, 
                            ref_7.student_id3 as c1, 
                            ref_6.ttt as c2, 
                            ref_7.student_id2 as c3, 
                            ref_5.xxxxxxxx as c4, 
                            ref_7.student_id2 as c5
                          from 
                            students3 as ref_8
                          where (1=1))))
            where ref_5.ttt /
-- 296638053
 ref_5.ttt) as subq_1
        inner join (select  
              ref_9.student_id3 as c0, 
              ref_9.student_id2 as c1, 
              ref_9.student_id3 as c2, 
              ref_9.student_id as c3, 
              ref_9.student_id3 as c4, 
              ref_9.student_id as c5, 
              ref_9.student_id3 as c6, 
              ref_9.student_id3 as c7, 
              ref_9.student_id3 as c8
            from 
              students as ref_9
            where null >
-- 1906705458
 (select ttt from students3)
                ) as subq_2
        on ((1=1))
      on (ref_4.student_id3 = subq_2.c0 )
    on (ref_0.student_id = subq_1.c2 )
where case when subq_1.c6 =
-- 245553303
 subq_1.c7 then JSON_PRETTY
-- 1260301462
(
      (select student_id4 from students3)
        ) else JSON_PRETTY
-- 1260301462
(
      (select student_id4 from students3)
        ) end
     /
-- 1053713271
 VALUES
-- 1472745083
(
    subq_1.c1)