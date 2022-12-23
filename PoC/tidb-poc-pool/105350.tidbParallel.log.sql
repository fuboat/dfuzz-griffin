select  
  ref_5.student_id4 as c0, 
  subq_1.c3 as c1, 
  subq_0.c4 as c2, 
  ref_2.xxxxxxxx as c3, 
  (select student_id3 from students)
     as c4, 
  ref_1.ttt as c5, 
  ref_3.ttt as c6, 
  51 as c7, 
  ref_3.ttt as c8, 
  ref_1.student_id4 as c9, 
  subq_0.c5 as c10, 
  subq_1.c0 as c11, 
  ref_2.student_id4 as c12, 
  ref_3.ttt as c13, 
  ref_5.student_id4 as c14, 
  MOD
-- 2022337363
(
    subq_0.c3,
    AES_DECRYPT
-- 1135771559
(
      subq_0.c0,
      ref_5.student_id4)) as c15, 
  subq_1.c2 as c16
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where (ref_0.student_id4 =
-- 846811127
 ref_0.ttt) 
          or ((1<>1))) as subq_0
    left join students3 as ref_1
          inner join students3 as ref_2
          on (((ref_2.xxxxxxxx OR
-- 1541027284
 ref_2.ttt) 
                and (ref_2.student_id4 |
-- 378469911
 ref_1.ttt)) 
              and ((ref_1.ttt AND
-- 1344247686
 ref_1.ttt) 
                or ((ref_2.ttt &&
-- 1330573317
 (select ttt from students3)
                      ) 
                  or (ref_2.xxxxxxxx is NULL))))
        right join students3 as ref_3
            inner join students as ref_4
            on (ref_4.student_id2 is NULL)
          inner join students3 as ref_5
          on (ref_4.student_id3 = ref_5.student_id4 )
        on ((1=1))
      inner join (select  
            ref_6.student_id3 as c0, 
            ref_8.student_id as c1, 
            ref_7.xxxxxxxx as c2, 
            ref_6.student_id3 as c3, 
            ref_8.student_id3 as c4
          from 
            students as ref_6
                  right join students3 as ref_7
                  on (ref_7.xxxxxxxx <
-- 889023311
 ref_7.xxxxxxxx)
                right join students as ref_8
                on (ref_7.xxxxxxxx &&
-- 1255179497
 ref_7.ttt)
              right join students as ref_9
                right join students as ref_10
                on ((select ttt from students3)
                       MOD
-- 1175526309
 ref_10.student_id2)
              on (ref_8.student_id2 is NULL)
          where (ref_7.ttt AND
-- 425245975
 37) 
            and (ref_7.xxxxxxxx LIKE
-- 1900553541
 ref_9.student_id2)) as subq_1
      on (ref_1.ttt LIKE
-- 1328104339
 ref_3.ttt)
    on (ref_4.student_id2 is not NULL)
where (subq_0.c2 is not NULL) 
  or (subq_1.c1 <=
-- 1238433452
 WEEK
-- 1588673369
(
      subq_0.c3,
      VALUES
-- 1612071710
(
        subq_1.c2)))