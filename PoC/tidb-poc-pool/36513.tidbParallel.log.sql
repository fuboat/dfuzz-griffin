select  
  nullif(11,
    ref_8.student_id4) as c0, 
  subq_0.c1 as c1, 
  CEILING
-- 1498099235
(
    subq_0.c0) as c2, 
  subq_1.c3 as c3, 
  ref_7.student_id4 as c4, 
  ref_9.ttt as c5, 
  4 as c6, 
  subq_3.c21 as c7, 
  subq_1.c2 as c8, 
  subq_2.c0 as c9, 
  subq_0.c9 as c10, 
  ref_9.ttt as c11, 
  subq_3.c13 as c12, 
  subq_0.c9 as c13, 
  subq_1.c2 as c14
from 
  (select  
            ref_1.student_id3 as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id3 as c2, 
            ref_1.student_id2 as c3, 
            ref_2.student_id3 as c4, 
            69 as c5, 
            ref_2.student_id3 as c6, 
            ref_1.student_id2 as c7, 
            ref_0.student_id as c8, 
            ref_1.student_id as c9, 
            ref_2.student_id2 as c10, 
            ref_0.student_id as c11, 
            ref_1.student_id2 as c12, 
            ref_2.student_id3 as c13, 
            ref_1.student_id2 as c14
          from 
            students as ref_0
              inner join students as ref_1
                inner join students as ref_2
                on ((1=1))
              on (ref_0.student_id3 = ref_1.student_id )
          where null &
-- 1783032263
 ref_0.student_id3) as subq_0
      left join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id3 as c1, 
            ref_4.xxxxxxxx as c2, 
            ref_5.student_id4 as c3, 
            ref_3.student_id3 as c4, 
            ref_4.student_id4 as c5, 
            72 as c6, 
            ref_5.ttt as c7, 
            ref_4.ttt as c8
          from 
            students as ref_3
              left join students3 as ref_4
                left join students3 as ref_5
                on ((1<>1))
              on (((1<>1)) 
                  and (ref_5.xxxxxxxx OR
-- 1265966581
 ref_3.student_id2))
          where (select student_id4 from students3)
               >
-- 1343478024
 ref_5.student_id4) as subq_1
      on (null %
-- 1482437079
 null)
    inner join (select  
            ref_6.student_id as c0, 
            ref_6.student_id as c1, 
            ref_6.student_id2 as c2
          from 
            students as ref_6
          where null <=
-- 1464854669
 null) as subq_2
      left join students3 as ref_7
          inner join students3 as ref_8
            left join students3 as ref_9
            on (ref_8.student_id4 is NULL)
          on (ref_7.xxxxxxxx <>
-- 921237783
 ref_9.student_id4)
        right join (select  
              ref_10.ttt as c0, 
              ref_10.xxxxxxxx as c1, 
              ref_10.ttt as c2, 
              ref_10.student_id4 as c3, 
              ref_10.ttt as c4, 
              ref_10.xxxxxxxx as c5, 
              ref_10.student_id4 as c6, 
              ref_10.xxxxxxxx as c7, 
              ref_10.student_id4 as c8, 
              ref_10.student_id4 as c9, 
              ref_10.ttt as c10, 
              (select student_id3 from students)
                 as c11, 
              ref_10.xxxxxxxx as c12, 
              ref_10.student_id4 as c13, 
              ref_10.ttt as c14, 
              ref_10.xxxxxxxx as c15, 
              ref_10.student_id4 as c16, 
              ref_10.xxxxxxxx as c17, 
              ref_10.xxxxxxxx as c18, 
              ref_10.ttt as c19, 
              ref_10.student_id4 as c20, 
              ref_10.xxxxxxxx as c21
            from 
              students3 as ref_10
            where ref_10.ttt OR
-- 847022408
 ref_10.ttt) as subq_3
        on ((1=1))
      on (subq_3.c0 ^
-- 445807658
 subq_3.c0)
    on ((select xxxxxxxx from students3)
           is not NULL)
where ((subq_0.c7 is not NULL) 
    and (subq_3.c5 ^
-- 1228198003
 subq_0.c10)) 
  or (subq_3.c5 <>
-- 568435215
 VALUES
-- 614439959
(
      subq_3.c1))