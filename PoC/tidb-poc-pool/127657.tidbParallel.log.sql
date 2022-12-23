select  
  subq_2.c0 as c0, 
  subq_1.c0 as c1, 
  JSON_REMOVE
-- 1522570569
(
    subq_0.c4,
    subq_0.c5) as c2, 
  subq_1.c0 as c3, 
  subq_2.c0 as c4, 
  subq_2.c0 as c5
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.student_id4 as c3, 
          case when EXISTS (
              select  
                  ref_0.ttt as c0, 
                  ref_1.student_id4 as c1, 
                  ref_0.ttt as c2, 
                  ref_0.student_id4 as c3, 
                  ref_0.xxxxxxxx as c4, 
                  ref_0.student_id4 as c5, 
                  ref_0.student_id4 as c6, 
                  ref_0.student_id4 as c7, 
                  ref_1.xxxxxxxx as c8, 
                  ref_0.ttt as c9, 
                  ref_1.ttt as c10, 
                  5 as c11, 
                  ref_0.ttt as c12
                from 
                  students3 as ref_1
                where (1<>1)) then ref_0.student_id4 else ref_0.student_id4 end
             as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where ((ref_0.xxxxxxxx LIKE
-- 649826567
 ref_0.ttt) 
            and (ref_0.xxxxxxxx /
-- 296638053
 (select xxxxxxxx from students3)
                )) 
          and ((ref_0.xxxxxxxx %
-- 650376838
 ref_0.ttt) 
            or ((1=1)))) as subq_0
    left join (select  
            ref_2.student_id4 as c0
          from 
            students3 as ref_2
          where ref_2.student_id4 OR
-- 652055793
 ref_2.ttt) as subq_1
      right join (select  
            ref_3.student_id3 as c0
          from 
            students as ref_3
                right join students3 as ref_4
                on (ref_3.student_id3 is NULL)
              left join students3 as ref_5
                left join students3 as ref_6
                on (ref_6.xxxxxxxx LIKE
-- 649826567
 ref_6.ttt)
              on ((ref_3.student_id3 <=
-- 73333996
 ref_4.ttt) 
                  and ((1<>1)))
          where ref_6.student_id4 /
-- 1972451449
 ref_5.student_id4) as subq_2
      on (EXISTS (
          select  
              subq_2.c0 as c0, 
              subq_1.c0 as c1, 
              ref_7.student_id2 as c2, 
              subq_2.c0 as c3, 
              ref_7.student_id3 as c4
            from 
              students as ref_7
            where ref_7.student_id2 ||
-- 557878660
 (select xxxxxxxx from students3)
                ))
    on ((select xxxxxxxx from students3)
           AND
-- 1638341203
 subq_0.c5)
where (subq_0.c0 !=
-- 1180889079
 case when subq_0.c1 is not NULL then subq_0.c0 else subq_0.c0 end
      ) 
  and (VALUES
-- 1146405071
(
      subq_0.c5) <>
-- 177459948
 subq_0.c5)