select  
  ref_10.xxxxxxxx as c0, 
  ref_11.xxxxxxxx as c1
from 
  (select  
          ref_3.student_id2 as c0, 
          ref_2.student_id4 as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_0.student_id4 as c3, 
          ref_2.ttt as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
              inner join students as ref_1
                left join students3 as ref_2
                on ((1<>1))
              on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
            right join students as ref_3
            on (45 <>
-- 638422090
 null)
        where EXISTS (
          select  
              ref_6.ttt as c0, 
              ref_4.student_id2 as c1, 
              ref_4.student_id3 as c2, 
              ref_3.student_id3 as c3, 
              ref_4.student_id3 as c4
            from 
              students as ref_4
                left join students as ref_5
                  right join students3 as ref_6
                  on (ref_6.ttt OR
-- 1788014412
 ref_2.xxxxxxxx)
                on (ref_0.xxxxxxxx &
-- 1036140795
 ref_3.student_id)
            where ref_0.student_id4 MOD
-- 2016764524
 ref_0.ttt)) as subq_0
    inner join students as ref_7
          left join students as ref_8
          on (EXISTS (
              select  
                  ref_7.student_id as c0, 
                  ref_8.student_id as c1, 
                  ref_8.student_id2 as c2, 
                  ref_8.student_id3 as c3, 
                  (select student_id3 from students)
                     as c4, 
                  ref_8.student_id as c5, 
                  ref_8.student_id3 as c6, 
                  ref_9.student_id4 as c7, 
                  ref_7.student_id as c8, 
                  ref_8.student_id as c9, 
                  ref_9.ttt as c10, 
                  (select student_id from students)
                     as c11
                from 
                  students3 as ref_9
                where ref_9.ttt MOD
-- 1184214677
 ref_9.xxxxxxxx))
        left join students3 as ref_10
          left join students3 as ref_11
              right join students3 as ref_12
              on (ref_11.xxxxxxxx is NULL)
            inner join students3 as ref_13
            on (ref_12.ttt = ref_13.ttt )
          on (ref_10.ttt !=
-- 596516649
 ref_10.xxxxxxxx)
        on ((ref_13.xxxxxxxx /
-- 1351797369
 ref_12.xxxxxxxx) 
            or (ref_12.ttt <=
-- 745425661
 ref_11.ttt))
      inner join (select  
            ref_14.xxxxxxxx as c0, 
            ref_14.student_id4 as c1, 
            ref_14.student_id4 as c2, 
            ref_14.xxxxxxxx as c3, 
            ref_14.ttt as c4, 
            ref_14.xxxxxxxx as c5, 
            ref_14.student_id4 as c6
          from 
            students3 as ref_14
          where (1<>1)) as subq_1
      on (((ref_11.xxxxxxxx MOD
-- 1874799051
 ref_13.xxxxxxxx) 
            and (ref_11.ttt *
-- 1409959708
 (select student_id from students)
                )) 
          or ((subq_1.c5 &&
-- 160051528
 subq_1.c0) 
            or (EXISTS (
              select  
                  ref_12.xxxxxxxx as c0
                from 
                  students as ref_15
                where (1=1)))))
    on (subq_0.c0 = ref_8.student_id )
where VALUES
-- 1334600469
(
    ref_12.xxxxxxxx) <=
-- 1977648522
 subq_1.c0