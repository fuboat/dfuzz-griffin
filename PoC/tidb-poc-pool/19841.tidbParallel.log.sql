select  
  subq_0.c4 as c0, 
  GREATEST
-- 268081244
(
    ref_21.xxxxxxxx,
    subq_0.c6) as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_2.ttt as c2, 
          ref_1.student_id4 as c3, 
          ref_1.student_id4 as c4, 
          ref_2.ttt as c5, 
          ref_2.ttt as c6, 
          ref_1.student_id4 as c7, 
          ref_0.student_id2 as c8
        from 
          students as ref_0
              right join students3 as ref_1
              on (ref_1.xxxxxxxx is not NULL)
            left join students3 as ref_2
            on (ref_0.student_id2 = ref_2.student_id4 )
        where ref_2.xxxxxxxx /
-- 841548634
 ref_1.ttt) as subq_0
    inner join students3 as ref_3
          inner join students3 as ref_4
            inner join students3 as ref_5
              inner join students as ref_6
              on (ref_5.ttt <
-- 898073077
 ref_5.ttt)
            on ((1=1))
          on (ref_6.student_id !=
-- 865543722
 ref_6.student_id)
        inner join (select  
                ref_7.ttt as c0, 
                ref_7.ttt as c1, 
                ref_7.student_id4 as c2, 
                ref_7.student_id4 as c3, 
                23 as c4, 
                ref_7.xxxxxxxx as c5, 
                ref_7.xxxxxxxx as c6, 
                ref_7.ttt as c7, 
                ref_7.xxxxxxxx as c8, 
                ref_7.student_id4 as c9, 
                ref_7.ttt as c10, 
                ref_7.student_id4 as c11, 
                ref_7.xxxxxxxx as c12, 
                ref_7.ttt as c13, 
                ref_7.student_id4 as c14, 
                (select xxxxxxxx from students3)
                   as c15, 
                ref_7.xxxxxxxx as c16, 
                ref_7.xxxxxxxx as c17, 
                (select ttt from students3)
                   as c18
              from 
                students3 as ref_7
              where (select student_id3 from students)
                   is NULL) as subq_1
          left join students3 as ref_8
            inner join students as ref_9
              inner join students3 as ref_10
                  inner join students3 as ref_11
                  on ((1=1))
                left join students as ref_12
                on (ref_12.student_id2 <>
-- 2063481264
 ref_11.ttt)
              on (ref_9.student_id2 = ref_10.student_id4 )
            on (ref_9.student_id AND
-- 1734833957
 ref_10.ttt)
          on (ref_12.student_id2 <=
-- 1230293640
 subq_1.c10)
        on ((1=1))
      inner join students as ref_13
          inner join students as ref_14
          on (null ^
-- 323537084
 (select ttt from students3)
                )
        left join students as ref_15
            left join students3 as ref_16
                inner join students as ref_17
                on (ref_16.student_id4 = ref_17.student_id )
              left join students as ref_18
              on (ref_16.ttt !=
-- 1770016228
 ref_16.student_id4)
            on (((((1=1)) 
                    and ((1=1))) 
                  or (ref_15.student_id2 is not NULL)) 
                and (EXISTS (
                  select  
                      ref_18.student_id3 as c0, 
                      ref_15.student_id as c1, 
                      ref_15.student_id as c2, 
                      ref_17.student_id3 as c3, 
                      ref_17.student_id3 as c4, 
                      ref_15.student_id2 as c5, 
                      ref_18.student_id as c6, 
                      (select ttt from students3)
                         as c7, 
                      ref_19.student_id as c8, 
                      ref_17.student_id3 as c9
                    from 
                      students as ref_19
                    where (1=1))))
          inner join students3 as ref_20
            left join students3 as ref_21
            on (ref_21.ttt ||
-- 1482606669
 ref_21.xxxxxxxx)
          on (ref_17.student_id is not NULL)
        on ((ref_16.ttt %
-- 926987596
 (select xxxxxxxx from students3)
                ) 
            and (ref_21.ttt /
-- 1311824334
 ref_21.ttt))
      on ((((1<>1)) 
            and (((1=1)) 
              and (subq_1.c8 &
-- 511066057
 subq_1.c10))) 
          or (ref_13.student_id2 %
-- 2110518776
 ref_4.ttt))
    on (subq_1.c18 AND
-- 1361039674
 coalesce(ref_16.ttt,
          subq_0.c6))
where ref_15.student_id2 |
-- 314219929
 VALUES
-- 419795180
(
    ref_21.ttt)