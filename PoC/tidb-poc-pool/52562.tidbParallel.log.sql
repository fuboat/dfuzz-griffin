select  
  ref_10.student_id4 as c0, 
  case when (EXISTS (
        select  
            subq_0.c4 as c0, 
            ref_10.student_id4 as c1, 
            34 as c2, 
            ref_3.student_id as c3, 
            ref_5.student_id3 as c4, 
            ref_10.ttt as c5, 
            ref_13.student_id as c6, 
            ref_14.student_id2 as c7
          from 
            students as ref_14
                right join students3 as ref_15
                on (ref_15.xxxxxxxx &&
-- 269455306
 ref_8.xxxxxxxx)
              right join students3 as ref_16
              on (ref_15.student_id4 = ref_16.student_id4 )
          where (1<>1))) 
      and ((1=1)) then ref_12.student_id4 else ref_12.student_id4 end
     as c1, 
  subq_0.c0 as c2, 
  (select student_id from students)
     as c3, 
  ref_13.student_id as c4
from 
  (select  
          case when ref_1.ttt *
-- 1409959708
 ref_1.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c0, 
          ref_0.ttt as c1, 
          ref_1.ttt as c2, 
          ref_2.student_id as c3, 
          ref_1.ttt as c4, 
          ref_1.ttt as c5, 
          ref_1.student_id4 as c6
        from 
          students3 as ref_0
            left join students3 as ref_1
              left join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            on (ref_1.xxxxxxxx !=
-- 233665123
 ref_0.student_id4)
        where ref_2.student_id is NULL) as subq_0
    right join students as ref_3
        right join students as ref_4
                  inner join students as ref_5
                  on (ref_4.student_id3 <=
-- 1470503465
 ref_5.student_id)
                left join students as ref_6
                on ((select xxxxxxxx from students3)
                       <
-- 933110197
 null)
              inner join students as ref_7
              on (ref_6.student_id /
-- 1239036029
 ref_7.student_id)
            inner join students3 as ref_8
              inner join students3 as ref_9
              on (((1<>1)) 
                  and (ref_8.student_id4 <>
-- 437116466
 ref_9.student_id4))
            on ((1<>1))
          inner join students3 as ref_10
            left join students3 as ref_11
              left join students3 as ref_12
              on ((1<>1))
            on (ref_10.ttt = ref_11.ttt )
          on ((1<>1))
        on (ref_6.student_id3 is not NULL)
      inner join students as ref_13
      on (ref_12.ttt =
-- 298625210
 ref_8.ttt)
    on ((subq_0.c0 %
-- 1159126505
 ref_9.xxxxxxxx) 
        and (ref_9.xxxxxxxx OR
-- 104152274
 subq_0.c1))
where (((subq_0.c0 >=
-- 150517567
 ref_13.student_id2) 
      and (ref_3.student_id3 %
-- 1973594324
 ref_9.ttt)) 
    or (subq_0.c1 >
-- 1635905385
 subq_0.c4)) 
  and ((ref_8.ttt &
-- 1585990364
 subq_0.c0) 
    and (VALUES
-- 336428585
(
        ref_10.student_id4) >
-- 726371155
 ROUND
-- 1640272695
(
        ref_10.ttt,
        ref_3.student_id)))