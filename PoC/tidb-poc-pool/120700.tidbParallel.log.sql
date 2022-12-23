select  
  subq_0.c2 as c0, 
  ref_5.student_id3 as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          power
-- 485151039
(
            ref_1.xxxxxxxx,
            ref_1.ttt) as c1, 
          ref_1.ttt as c2
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id = ref_1.student_id4 )
        where (EXISTS (
            select  
                ref_0.student_id as c0, 
                ref_1.student_id4 as c1
              from 
                students as ref_2
              where ((ref_1.ttt is NULL) 
                  and ((select student_id from students)
                       /
-- 1164089636
 ref_1.student_id4)) 
                or (EXISTS (
                  select  
                      ref_1.student_id4 as c0, 
                      ref_2.student_id2 as c1, 
                      ref_3.student_id3 as c2, 
                      ref_3.student_id2 as c3, 
                      ref_2.student_id3 as c4
                    from 
                      students as ref_3
                    where (1=1))))) 
          or (ref_0.student_id2 !=
-- 1473269641
 ref_1.xxxxxxxx)) as subq_0
    left join students3 as ref_4
          inner join students as ref_5
            right join students as ref_6
                left join students3 as ref_7
                on (((1=1)) 
                    or (ref_7.ttt is NULL))
              left join students3 as ref_8
              on (ref_8.xxxxxxxx !=
-- 500504980
 ref_7.xxxxxxxx)
            on (ref_7.ttt *
-- 1756996798
 ref_5.student_id)
          on ((ref_7.xxxxxxxx ^
-- 1221117890
 ref_8.xxxxxxxx) 
              or (ref_7.ttt AND
-- 2044835613
 (select ttt from students3)
                  ))
        inner join students3 as ref_9
            right join students as ref_10
            on (ref_9.student_id4 = ref_10.student_id )
          left join (select  
                ref_11.xxxxxxxx as c0, 
                ref_11.student_id4 as c1, 
                ref_11.student_id4 as c2, 
                ref_11.student_id4 as c3
              from 
                students3 as ref_11
              where (1=1)) as subq_1
          on (ref_9.student_id4 = subq_1.c1 )
        on (ref_8.xxxxxxxx !=
-- 1567083802
 ref_9.ttt)
      right join (select  
              ref_12.ttt as c0
            from 
              students3 as ref_12
                inner join students as ref_13
                on (ref_13.student_id2 ^
-- 1944378903
 ref_12.xxxxxxxx)
            where ref_12.xxxxxxxx ^
-- 1425046326
 ref_12.ttt) as subq_2
        right join (select  
              ref_15.student_id3 as c0, 
              ref_14.student_id2 as c1
            from 
              students as ref_14
                left join students as ref_15
                on ((45 &&
-- 331053297
 ref_15.student_id2) 
                    or ((select ttt from students3)
                         !=
-- 1554430612
 null))
            where ((null <=
-- 1062526110
 null) 
                and (ref_15.student_id2 is NULL)) 
              and (ref_14.student_id3 >=
-- 951958779
 ref_14.student_id2)) as subq_3
        on (subq_2.c0 is not NULL)
      on ((ref_4.ttt &&
-- 317497243
 (select ttt from students3)
              ) 
          or (subq_3.c0 !=
-- 1360170055
 ref_5.student_id))
    on (((ref_7.ttt %
-- 1060381161
 ref_5.student_id2) 
          or (ref_7.xxxxxxxx <
-- 1597833693
 subq_3.c0)) 
        or ((ref_4.ttt >
-- 648774058
 ref_7.ttt) 
          and (subq_1.c0 MOD
-- 1527049398
 ref_4.xxxxxxxx)))
where VALUES
-- 2027569887
(
    ref_9.xxxxxxxx) &
-- 962672025
 ref_8.student_id4