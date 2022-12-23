select  
  ref_3.student_id4 as c0, 
  case when (select ttt from students3)
         MOD
-- 1682613748
 ref_13.ttt then subq_0.c0 else subq_0.c0 end
     as c1, 
  ref_5.student_id2 as c2, 
  ref_13.student_id4 as c3, 
  ref_7.student_id as c4, 
  ref_6.student_id4 as c5, 
  subq_1.c0 as c6, 
  3 as c7, 
  ref_0.student_id as c8
from 
  students as ref_0
          inner join students as ref_1
          on ((select xxxxxxxx from students3)
                 <=
-- 687579920
 ref_0.student_id3)
        inner join students as ref_2
                right join students3 as ref_3
                on ((1=1))
              inner join students as ref_4
              on (ref_3.student_id4 = ref_4.student_id )
            left join students as ref_5
              inner join students3 as ref_6
              on (ref_5.student_id3 = ref_6.student_id4 )
            on (ref_6.xxxxxxxx >
-- 2123100731
 ref_5.student_id2)
          left join students as ref_7
          on ((ref_3.xxxxxxxx !=
-- 376291125
 ref_3.ttt) 
              and ((1=1)))
        on (ref_0.student_id3 = ref_4.student_id )
      inner join (select  
            ref_9.student_id4 as c0
          from 
            students3 as ref_8
              inner join students3 as ref_9
              on ((1=1))
          where ref_8.student_id4 %
-- 1639672320
 ref_9.ttt) as subq_0
      on (ref_0.student_id AND
-- 1429696174
 (select ttt from students3)
            )
    inner join (select  
            ref_10.student_id2 as c0, 
            ref_12.student_id as c1, 
            ref_11.student_id as c2, 
            ref_10.student_id as c3, 
            ref_11.student_id2 as c4
          from 
            students as ref_10
              inner join students as ref_11
                right join students as ref_12
                on (null %
-- 1970996743
 ref_11.student_id)
              on ((null *
-- 139671172
 (select ttt from students3)
                      ) 
                  and (null !=
-- 977987422
 ref_10.student_id3))
          where (select xxxxxxxx from students3)
               <
-- 2111080261
 (select ttt from students3)
              ) as subq_1
      left join students3 as ref_13
      on (ref_13.ttt LIKE
-- 719713118
 ref_13.ttt)
    on (ref_6.ttt >=
-- 1654017501
 VALUES
-- 2133971114
(
          ref_3.ttt))
where ref_2.student_id2 MOD
-- 990608995
 ref_3.ttt