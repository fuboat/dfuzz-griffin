select  
  ref_7.ttt as c0, 
  ref_12.student_id4 as c1, 
  subq_1.c2 as c2, 
  subq_4.c1 as c3, 
  coalesce(nullif(subq_2.c0,
      subq_2.c0),
    nullif(subq_2.c9,
      subq_2.c10)) as c4
from 
  (select  
            ref_1.ttt as c0, 
            ref_1.xxxxxxxx as c1
          from 
            students3 as ref_0
              left join students3 as ref_1
              on (ref_0.student_id4 OR
-- 1711670882
 ref_1.ttt)
          where ref_0.xxxxxxxx |
-- 1210750266
 ref_1.student_id4) as subq_0
      right join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id as c1, 
              ref_2.student_id2 as c2, 
              ref_2.student_id as c3, 
              ref_2.student_id as c4, 
              (select xxxxxxxx from students3)
                 as c5, 
              ref_2.student_id2 as c6, 
              ref_2.student_id as c7
            from 
              students as ref_2
            where ref_2.student_id3 is NULL) as subq_1
        left join students as ref_3
                inner join students3 as ref_4
                  left join students as ref_5
                  on (ref_4.student_id4 = ref_5.student_id )
                on ((ref_4.ttt ||
-- 34956713
 (select ttt from students3)
                        ) 
                    or (EXISTS (
                      select  
                          ref_6.student_id3 as c0, 
                          ref_5.student_id3 as c1, 
                          ref_5.student_id3 as c2
                        from 
                          students as ref_6
                        where (1=1))))
              right join students3 as ref_7
              on ((select ttt from students3)
                     ||
-- 1683955381
 58)
            inner join students as ref_8
              right join students as ref_9
              on (((1=1)) 
                  and ((select xxxxxxxx from students3)
                       |
-- 1590713053
 (select xxxxxxxx from students3)
                      ))
            on ((ref_8.student_id2 /
-- 556202568
 ref_7.ttt) 
                and (ref_4.xxxxxxxx /
-- 546500941
 11))
          left join (select  
                ref_10.ttt as c0, 
                ref_10.student_id4 as c1, 
                ref_10.ttt as c2, 
                ref_10.ttt as c3, 
                ref_10.xxxxxxxx as c4, 
                ref_10.xxxxxxxx as c5, 
                ref_10.student_id4 as c6, 
                ref_10.ttt as c7, 
                ref_10.xxxxxxxx as c8, 
                ref_10.ttt as c9, 
                ref_10.ttt as c10, 
                ref_10.ttt as c11
              from 
                students3 as ref_10
              where ref_10.student_id4 ^
-- 1043376243
 ref_10.ttt) as subq_2
          on (ref_4.ttt = subq_2.c0 )
        on (ref_4.ttt <>
-- 1443911745
 subq_2.c4)
      on (subq_0.c0 !=
-- 1723810686
 subq_0.c1)
    inner join students as ref_11
          right join students3 as ref_12
          on (ref_11.student_id3 = ref_12.student_id4 )
        left join (select  
              ref_13.student_id3 as c0, 
              ref_13.student_id2 as c1, 
              ref_13.student_id as c2, 
              (select student_id4 from students3)
                 as c3, 
              ref_13.student_id2 as c4, 
              ref_13.student_id as c5
            from 
              students as ref_13
            where ref_13.student_id2 XOR
-- 791018654
 ref_13.student_id) as subq_3
        on ((null ^
-- 1351049773
 ref_12.xxxxxxxx) 
            or (ref_12.xxxxxxxx !=
-- 299872531
 ref_12.xxxxxxxx))
      left join (select  
            ref_14.xxxxxxxx as c0, 
            ref_14.student_id4 as c1, 
            ref_14.ttt as c2, 
            ref_14.ttt as c3
          from 
            students3 as ref_14
          where (select student_id4 from students3)
               /
-- 914576914
 ref_14.xxxxxxxx) as subq_4
      on (ref_11.student_id3 XOR
-- 495169080
 (select xxxxxxxx from students3)
            )
    on ((ref_4.xxxxxxxx is NULL) 
        and ((1<>1)))
where VALUES
-- 1650184072
(
    subq_2.c3) ^
-- 1351049773
 subq_4.c0