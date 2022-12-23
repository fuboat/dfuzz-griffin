select  
  subq_1.c3 as c0, 
  subq_1.c0 as c1, 
  subq_0.c1 as c2, 
  subq_1.c1 as c3, 
  subq_1.c0 as c4, 
  FIELD
-- 383722460
(
    subq_1.c0,
    subq_0.c0) as c5, 
  subq_1.c1 as c6
from 
  (select  
          ref_1.ttt as c0, 
          ref_2.student_id3 as c1
        from 
          students as ref_0
            right join students3 as ref_1
              right join students as ref_2
                right join students as ref_3
                on ((((select ttt from students3)
                           %
-- 684714733
 (select xxxxxxxx from students3)
                          ) 
                      or ((select xxxxxxxx from students3)
                           <=
-- 1456549611
 (select ttt from students3)
                          )) 
                    or (EXISTS (
                      select  
                          ref_4.student_id4 as c0, 
                          ref_4.ttt as c1, 
                          ref_4.ttt as c2, 
                          ref_4.xxxxxxxx as c3, 
                          ref_2.student_id as c4, 
                          ref_3.student_id as c5
                        from 
                          students3 as ref_4
                        where ref_4.ttt LIKE
-- 1646400734
 ref_4.ttt)))
              on (ref_1.ttt <=
-- 445810436
 ref_1.ttt)
            on ((1=1))
        where ref_1.ttt %
-- 650376838
 ref_1.ttt) as subq_0
    left join (select  
          (select student_id3 from students)
             as c0, 
          ref_9.xxxxxxxx as c1, 
          ref_6.student_id3 as c2, 
          ref_9.student_id4 as c3
        from 
          students3 as ref_5
                inner join students as ref_6
                on (ref_5.ttt &&
-- 2115172467
 ref_5.xxxxxxxx)
              right join students3 as ref_7
              on ((select student_id from students)
                     LIKE
-- 1819631361
 ref_6.student_id2)
            right join students as ref_8
              right join students3 as ref_9
              on (ref_8.student_id2 = ref_9.student_id4 )
            on ((ref_7.ttt MOD
-- 842898927
 ref_9.ttt) 
                and (ref_9.student_id4 &&
-- 1049783667
 ref_5.xxxxxxxx))
        where (((1<>1)) 
            and (ref_6.student_id2 is NULL)) 
          or ((ref_8.student_id2 *
-- 939183393
 ref_5.ttt) 
            and (ref_9.xxxxxxxx &
-- 613418791
 ref_5.ttt))) as subq_1
    on (VALUES
-- 2084261667
(
          subq_1.c0) LIKE
-- 1626136052
 subq_0.c0)
where subq_1.c2 is not NULL