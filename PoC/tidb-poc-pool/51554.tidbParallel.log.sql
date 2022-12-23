select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1
from 
  (select  
        ref_3.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        40 as c2, 
        ref_4.student_id as c3, 
        ref_1.student_id4 as c4, 
        ref_0.student_id as c5
      from 
        students as ref_0
                left join students3 as ref_1
                on (ref_1.ttt MOD
-- 990687681
 ref_1.ttt)
              inner join students3 as ref_2
              on (ref_2.xxxxxxxx <=
-- 1651945308
 ref_2.ttt)
            inner join students as ref_3
            on (ref_0.student_id2 = ref_3.student_id )
          right join students as ref_4
              left join students as ref_5
                inner join students as ref_6
                  left join students3 as ref_7
                  on (ref_7.ttt ||
-- 581045979
 ref_6.student_id3)
                on (ref_5.student_id &
-- 673424768
 ref_5.student_id2)
              on ((ref_7.student_id4 *
-- 816664702
 78) 
                  and (ref_7.ttt !=
-- 373347640
 ref_7.xxxxxxxx))
            left join students as ref_8
            on (100 is not NULL)
          on (ref_7.xxxxxxxx MOD
-- 1741462701
 ref_1.ttt)
      where ref_1.xxxxxxxx is NULL) as subq_0
where ((select ttt from students3)
       =
-- 573401868
 case when (EXISTS (
          select  
              ref_9.student_id4 as c0
            from 
              students3 as ref_9
            where ref_9.ttt *
-- 2011261157
 ref_9.xxxxxxxx)) 
        and ((1<>1)) then VALUES
-- 1830354908
(
        subq_0.c0) else VALUES
-- 1830354908
(
        subq_0.c0) end
      ) 
  or (case when (1<>1) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       &&
-- 1198335280
 subq_0.c0)