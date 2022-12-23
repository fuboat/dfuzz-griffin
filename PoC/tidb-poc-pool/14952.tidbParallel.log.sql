select  
  JSON_OBJECT
-- 1016499950
(
    subq_0.c3,
    ascii
-- 446041991
(
      subq_0.c13)) as c0, 
  subq_0.c5 as c1
from 
  (select  
        ref_6.student_id3 as c0, 
        ref_6.student_id2 as c1, 
        ref_4.student_id3 as c2, 
        ref_6.student_id2 as c3, 
        (select student_id4 from students3)
           as c4, 
        ref_5.student_id3 as c5, 
        ref_4.student_id as c6, 
        ref_0.student_id as c7, 
        ref_3.student_id3 as c8, 
        ref_4.student_id3 as c9, 
        ref_2.ttt as c10, 
        ref_2.student_id4 as c11, 
        ref_1.student_id3 as c12, 
        ref_0.student_id as c13
      from 
        students as ref_0
          left join students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            inner join students as ref_3
                right join students as ref_4
                on ((select ttt from students3)
                       *
-- 1713258270
 (select xxxxxxxx from students3)
                      )
              left join students as ref_5
                inner join students as ref_6
                on (EXISTS (
                    select  
                        ref_7.student_id as c0, 
                        90 as c1, 
                        ref_7.student_id3 as c2, 
                        ref_5.student_id as c3
                      from 
                        students as ref_7
                      where null |
-- 1543324176
 null))
              on (null &
-- 1469348094
 ref_6.student_id2)
            on (((1=1)) 
                or (ref_2.xxxxxxxx ||
-- 765326717
 (select ttt from students3)
                    ))
          on (44 XOR
-- 126107205
 ref_2.ttt)
      where ref_3.student_id2 &&
-- 894429689
 ref_2.ttt) as subq_0
where case when (((subq_0.c10 <=
-- 1335354340
 subq_0.c12) 
          or (subq_0.c10 XOR
-- 887077888
 subq_0.c10)) 
        and (subq_0.c1 is NULL)) 
      and (subq_0.c9 is not NULL) then case when EXISTS (
        select  
            ref_10.student_id as c0, 
            ref_9.xxxxxxxx as c1, 
            subq_0.c6 as c2
          from 
            students as ref_8
              inner join students3 as ref_9
                inner join students as ref_10
                on (ref_9.student_id4 = ref_10.student_id )
              on (ref_8.student_id = ref_10.student_id )
          where ref_9.ttt AND
-- 1750003033
 ref_9.xxxxxxxx) then VALUES
-- 63056055
(
        subq_0.c10) else VALUES
-- 63056055
(
        subq_0.c10) end
       else case when EXISTS (
        select  
            ref_10.student_id as c0, 
            ref_9.xxxxxxxx as c1, 
            subq_0.c6 as c2
          from 
            students as ref_8
              inner join students3 as ref_9
                inner join students as ref_10
                on (ref_9.student_id4 = ref_10.student_id )
              on (ref_8.student_id = ref_10.student_id )
          where ref_9.ttt AND
-- 1750003033
 ref_9.xxxxxxxx) then VALUES
-- 63056055
(
        subq_0.c10) else VALUES
-- 63056055
(
        subq_0.c10) end
       end
     MOD
-- 2004504234
 subq_0.c10