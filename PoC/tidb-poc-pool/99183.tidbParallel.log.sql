select  
  ref_8.ttt as c0, 
  subq_1.c5 as c1, 
  subq_1.c5 as c2
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id as c7, 
            ref_0.student_id3 as c8, 
            ref_0.student_id3 as c9, 
            ref_0.student_id as c10, 
            ref_0.student_id as c11
          from 
            students as ref_0
          where null &
-- 648732992
 (select ttt from students3)
              ) as subq_0
      right join students3 as ref_1
      on ((ref_1.ttt >
-- 144511610
 ref_1.xxxxxxxx) 
          or (ref_1.xxxxxxxx is not NULL))
    inner join students3 as ref_2
          right join students as ref_3
          on (ref_2.ttt %
-- 1970996743
 ref_2.ttt)
        left join students as ref_4
        on ((select student_id4 from students3)
               OR
-- 2082360401
 ref_2.ttt)
      inner join (select  
              ref_5.ttt as c0, 
              ref_5.ttt as c1, 
              ref_5.ttt as c2, 
              ref_5.xxxxxxxx as c3, 
              ref_5.student_id4 as c4, 
              ref_5.xxxxxxxx as c5, 
              ref_5.ttt as c6, 
              ref_5.ttt as c7, 
              ref_5.xxxxxxxx as c8, 
              ref_5.xxxxxxxx as c9
            from 
              students3 as ref_5
            where (1=1)) as subq_1
        left join students3 as ref_6
          inner join students as ref_7
            inner join students3 as ref_8
            on (ref_7.student_id2 = ref_8.student_id4 )
          on (ref_6.ttt = ref_8.ttt )
        on ((1<>1))
      on (ref_2.student_id4 = ref_6.student_id4 )
    on ((99 is not NULL) 
        and (ref_6.xxxxxxxx *
-- 139671172
 ref_1.ttt))
where (ref_1.ttt <
-- 402263674
 VALUES
-- 1677930180
(
      ref_4.student_id)) 
  or (((subq_0.c8 <
-- 1364666764
 INSTR
-- 1355721112
(
          ref_8.ttt,
          subq_1.c1)) 
      and (EXISTS (
        select  
            subq_1.c7 as c0, 
            ref_2.ttt as c1, 
            ref_8.xxxxxxxx as c2
          from 
            students3 as ref_9
                left join students3 as ref_10
                on (subq_1.c9 >
-- 2123100731
 subq_1.c3)
              left join students3 as ref_11
              on (((1=1)) 
                  or (subq_1.c6 *
-- 939183393
 ref_2.xxxxxxxx))
          where ref_8.student_id4 ||
-- 581045979
 ref_9.student_id4))) 
    and (ref_2.ttt is not NULL))