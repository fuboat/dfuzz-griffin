select  
  coalesce(ref_7.student_id4,
    ref_2.student_id) as c0, 
  subq_1.c1 as c1
from 
  students as ref_0
        inner join students as ref_1
              inner join students as ref_2
                inner join students as ref_3
                on (EXISTS (
                    select  
                        66 as c0, 
                        ref_4.student_id4 as c1, 
                        ref_4.ttt as c2, 
                        (select student_id3 from students)
                           as c3, 
                        ref_3.student_id3 as c4, 
                        ref_4.xxxxxxxx as c5
                      from 
                        students3 as ref_4
                      where ref_4.xxxxxxxx is not NULL))
              on (ref_1.student_id = ref_2.student_id )
            left join students as ref_5
            on ((select ttt from students3)
                   ^
-- 1883271621
 (select ttt from students3)
                  )
          right join students as ref_6
            left join students3 as ref_7
              left join students3 as ref_8
              on ((ref_7.ttt &
-- 1883490248
 ref_8.xxxxxxxx) 
                  and (ref_7.ttt is not NULL))
            on ((1<>1))
          on ((1<>1))
        on ((1<>1))
      right join (select  
            (select student_id3 from students)
               as c0, 
            ref_9.student_id4 as c1, 
            ref_9.ttt as c2, 
            ref_9.ttt as c3, 
            ref_9.ttt as c4, 
            ref_9.student_id4 as c5, 
            ref_9.ttt as c6, 
            ref_9.ttt as c7, 
            ref_9.student_id4 as c8, 
            ref_9.student_id4 as c9, 
            ref_9.xxxxxxxx as c10, 
            ref_9.student_id4 as c11, 
            ref_9.student_id4 as c12, 
            ref_9.student_id4 as c13, 
            ref_9.xxxxxxxx as c14, 
            ref_9.xxxxxxxx as c15, 
            ref_9.student_id4 as c16, 
            ref_9.xxxxxxxx as c17, 
            ref_9.ttt as c18, 
            ref_9.ttt as c19, 
            ref_9.student_id4 as c20, 
            ref_9.student_id4 as c21, 
            ref_9.student_id4 as c22, 
            ref_9.student_id4 as c23, 
            ref_9.student_id4 as c24, 
            ref_9.ttt as c25, 
            ref_9.xxxxxxxx as c26, 
            ref_9.ttt as c27, 
            ref_9.student_id4 as c28, 
            ref_9.ttt as c29
          from 
            students3 as ref_9
          where ref_9.ttt ||
-- 896164255
 ref_9.xxxxxxxx) as subq_0
      on (ref_6.student_id3 = subq_0.c0 )
    inner join (select  
          ref_10.student_id2 as c0, 
          ref_10.student_id3 as c1, 
          ref_10.student_id as c2, 
          ref_10.student_id as c3, 
          ref_10.student_id3 as c4, 
          ref_10.student_id2 as c5, 
          ref_10.student_id2 as c6, 
          ref_10.student_id2 as c7, 
          ref_10.student_id2 as c8, 
          ref_10.student_id2 as c9
        from 
          students as ref_10
        where ref_10.student_id2 is not NULL) as subq_1
    on (subq_0.c3 ||
-- 233704423
 ref_5.student_id)
where (subq_0.c15 <
-- 663114934
 ref_8.xxxxxxxx) 
  or (VALUES
-- 1387518312
(
      subq_0.c14) =
-- 1770086200
 null)