select  
  ref_6.student_id as c0
from 
  students3 as ref_0
          left join students as ref_1
              inner join students as ref_2
              on ((select ttt from students3)
                     |
-- 1859031536
 ref_2.student_id3)
            inner join students as ref_3
              inner join students as ref_4
                  right join students3 as ref_5
                  on ((ref_5.xxxxxxxx is NULL) 
                      or (ref_5.xxxxxxxx <=
-- 1431419379
 ref_5.ttt))
                inner join students as ref_6
                on ((ref_4.student_id3 =
-- 1065311705
 ref_5.ttt) 
                    or (ref_5.student_id4 %
-- 149798315
 null))
              on (ref_6.student_id2 is NULL)
            on (ref_3.student_id <
-- 933110197
 ref_5.xxxxxxxx)
          on (ref_0.xxxxxxxx OR
-- 37487770
 ref_5.ttt)
        inner join students as ref_7
        on ((ref_0.xxxxxxxx is NULL) 
            and (ref_2.student_id &
-- 1264095060
 ref_5.xxxxxxxx))
      right join (select  
            ref_8.ttt as c0, 
            ref_8.student_id4 as c1, 
            ref_8.ttt as c2, 
            ref_8.xxxxxxxx as c3, 
            ref_8.xxxxxxxx as c4, 
            ref_8.xxxxxxxx as c5, 
            ref_8.ttt as c6, 
            ref_8.student_id4 as c7, 
            ref_8.xxxxxxxx as c8
          from 
            students3 as ref_8
          where ref_8.ttt >
-- 1566288819
 (select xxxxxxxx from students3)
              ) as subq_0
      on (ref_3.student_id3 = subq_0.c1 )
    inner join (select  
            ref_9.student_id as c0, 
            16 as c1, 
            ref_9.student_id as c2
          from 
            students as ref_9
          where ref_9.student_id2 OR
-- 1748806355
 ref_9.student_id) as subq_1
      right join (select  
            ref_10.ttt as c0
          from 
            students3 as ref_10
          where (ref_10.xxxxxxxx is NULL) 
            or (ref_10.student_id4 !=
-- 35005211
 (select xxxxxxxx from students3)
                )) as subq_2
      on (EXISTS (
          select  
              subq_1.c2 as c0, 
              subq_2.c0 as c1, 
              subq_2.c0 as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_11.ttt as c4, 
              subq_2.c0 as c5, 
              10 as c6
            from 
              students3 as ref_11
                right join students as ref_12
                on (ref_11.ttt /
-- 1139901474
 ref_11.xxxxxxxx)
            where ref_11.ttt =
-- 296864819
 ref_12.student_id3))
    on (VALUES
-- 2070199088
(
          ref_1.student_id2) |
-- 2033505236
 ref_2.student_id2)
where subq_1.c0 >
-- 1682085273
 ref_6.student_id