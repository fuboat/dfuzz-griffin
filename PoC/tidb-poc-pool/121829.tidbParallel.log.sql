select  
  subq_1.c1 as c0, 
  ref_6.ttt as c1, 
  subq_0.c0 as c2, 
  ref_4.student_id4 as c3, 
  JSON_EXTRACT
-- 353511414
(
    ref_4.xxxxxxxx,
    case when ref_4.ttt <=
-- 654887343
 ref_7.student_id then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
      ) as c4, 
  ref_5.ttt as c5
from 
  students as ref_0
    inner join (select  
            ref_1.student_id as c0
          from 
            students as ref_1
          where null XOR
-- 959372260
 (select ttt from students3)
              ) as subq_0
      right join students as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id3 = ref_3.student_id4 )
            right join students3 as ref_4
              inner join students3 as ref_5
              on (ref_4.student_id4 <
-- 1359512183
 ref_4.student_id4)
            on (ref_5.student_id4 XOR
-- 826047641
 ref_3.ttt)
          inner join students3 as ref_6
            left join students as ref_7
              inner join students as ref_8
              on ((select xxxxxxxx from students3)
                     |
-- 1605539862
 (select xxxxxxxx from students3)
                    )
            on ((1<>1))
          on (ref_5.student_id4 = ref_6.student_id4 )
        right join (select  
              ref_9.student_id as c0, 
              ref_9.student_id2 as c1
            from 
              students as ref_9
                left join students as ref_10
                  inner join students3 as ref_11
                  on (ref_10.student_id = ref_11.student_id4 )
                on ((1<>1))
            where ref_10.student_id2 !=
-- 1967513926
 ref_9.student_id) as subq_1
        on (ref_4.student_id4 %
-- 184803526
 ref_4.xxxxxxxx)
      on (subq_0.c0 = ref_2.student_id )
    on (((1=1)) 
        and (ref_5.xxxxxxxx =
-- 1335939811
 ref_2.student_id2))
where (ref_3.xxxxxxxx &
-- 1474612399
 ref_3.ttt) 
  or ((VALUES
-- 1001271361
(
        ref_4.ttt) /
-- 1350573793
 ref_6.ttt) 
    and (((1=1)) 
      and (ref_2.student_id2 &&
-- 270744729
 ref_5.xxxxxxxx)))