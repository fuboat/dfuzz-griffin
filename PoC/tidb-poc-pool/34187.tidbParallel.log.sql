select  
  ref_4.student_id2 as c0
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id as c3, 
            72 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id3 as c6, 
            (select student_id2 from students)
               as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id2 as c9, 
            ref_0.student_id2 as c10
          from 
            students as ref_0
          where (1=1)) as subq_0
      right join (select  
            ref_2.student_id4 as c0
          from 
            students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
          where ref_2.ttt AND
-- 1448703729
 ref_2.xxxxxxxx) as subq_1
      on (((null *
-- 155324914
 subq_0.c8) 
            or (subq_0.c4 !=
-- 35005211
 null)) 
          or (null <>
-- 1472713773
 subq_0.c1))
    left join (select  
            ref_3.student_id4 as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.xxxxxxxx as c2, 
            ref_3.xxxxxxxx as c3, 
            ref_3.xxxxxxxx as c4
          from 
            students3 as ref_3
          where (ref_3.ttt is NULL) 
            and (ref_3.student_id4 =
-- 555996658
 58)) as subq_2
      inner join students as ref_4
              inner join students3 as ref_5
              on ((1=1))
            left join students as ref_6
            on ((ref_5.ttt *
-- 1573363368
 ref_6.student_id3) 
                and (ref_6.student_id is NULL))
          inner join (select  
                ref_7.student_id as c0, 
                ref_7.student_id2 as c1
              from 
                students as ref_7
              where ref_7.student_id2 XOR
-- 1001089438
 65) as subq_3
          on (ref_5.ttt ^
-- 1272796157
 ref_5.xxxxxxxx)
        left join students3 as ref_8
        on (ref_5.student_id4 is not NULL)
      on ((1<>1))
    on ((select xxxxxxxx from students3)
           >=
-- 364319529
 ref_5.ttt)
where VALUES
-- 30817357
(
    subq_2.c1) ||
-- 1617876982
 ref_8.ttt