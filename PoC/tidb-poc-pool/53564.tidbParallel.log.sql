select  
  ref_3.ttt as c0, 
  ref_7.student_id2 as c1, 
  nullif(ADDTIME
-- 29702765
(
      subq_1.c2,
      ref_7.student_id),
    ref_8.xxxxxxxx) as c2
from 
  students as ref_0
      right join students3 as ref_1
      on (ref_0.student_id2 <>
-- 951958779
 ref_0.student_id)
    inner join (select  
              ref_2.student_id3 as c0, 
              ref_2.student_id as c1
            from 
              students as ref_2
            where ref_2.student_id &
-- 544840575
 null) as subq_0
        left join students3 as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id4 = ref_4.student_id4 )
            left join students as ref_5
              inner join students as ref_6
              on (((32 is NULL) 
                    or (ref_6.student_id %
-- 1065953055
 (select ttt from students3)
                        )) 
                  and (ref_6.student_id is NULL))
            on ((select student_id from students)
                   is NULL)
          right join students as ref_7
            right join students3 as ref_8
            on ((27 is not NULL) 
                and (ref_8.xxxxxxxx <
-- 1439646991
 (select xxxxxxxx from students3)
                    ))
          on (ref_6.student_id2 = ref_8.student_id4 )
        on (ref_4.ttt =
-- 1479214144
 ref_8.ttt)
      inner join (select  
            ref_10.student_id as c0, 
            ref_10.student_id3 as c1, 
            ref_10.student_id as c2
          from 
            students3 as ref_9
              inner join students as ref_10
                left join students as ref_11
                on ((1<>1))
              on ((ref_9.ttt *
-- 1090313984
 ref_10.student_id2) 
                  and (ref_10.student_id3 is not NULL))
          where ref_9.xxxxxxxx ||
-- 364368059
 ref_11.student_id) as subq_1
      on (ref_5.student_id2 <>
-- 1336772066
 ref_3.xxxxxxxx)
    on (ref_3.ttt OR
-- 562823723
 ref_4.xxxxxxxx)
where VALUES
-- 987544444
(
    ref_4.xxxxxxxx) /
-- 1543291530
 subq_0.c1