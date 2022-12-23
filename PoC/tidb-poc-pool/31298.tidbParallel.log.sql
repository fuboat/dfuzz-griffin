select  
  REPEAT
-- 1640039908
(
    subq_0.c6,
    (select student_id from students)
      ) as c0, 
  subq_0.c9 as c1, 
  coalesce(subq_0.c7,
    subq_0.c5) as c2
from 
  (select  
        ref_4.student_id4 as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_3.xxxxxxxx as c2, 
        30 as c3, 
        ref_4.student_id4 as c4, 
        ref_2.xxxxxxxx as c5, 
        ref_4.student_id4 as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_1.ttt as c8, 
        LEFT
-- 1766092489
(
          ref_0.ttt,
          ref_4.xxxxxxxx) as c9, 
        case when ref_0.xxxxxxxx &
-- 1645722402
 ref_0.xxxxxxxx then ref_4.student_id4 else ref_4.student_id4 end
           as c10
      from 
        students3 as ref_0
          left join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.ttt <
-- 896179453
 ref_1.ttt)
            inner join students3 as ref_3
              left join students3 as ref_4
              on ((ref_3.xxxxxxxx |
-- 1070058320
 ref_3.xxxxxxxx) 
                  and ((ref_4.ttt is not NULL) 
                    or (ref_4.ttt is not NULL)))
            on ((((select xxxxxxxx from students3)
                       ^
-- 790104068
 ref_4.ttt) 
                  and (ref_3.xxxxxxxx /
-- 690111448
 ref_2.ttt)) 
                or (ref_3.xxxxxxxx MOD
-- 1863519112
 ref_4.ttt))
          on ((ref_0.xxxxxxxx %
-- 204439060
 (select ttt from students3)
                  ) 
              and (92 is not NULL))
      where EXISTS (
        select  
            ref_7.ttt as c0, 
            ref_1.ttt as c1
          from 
            students3 as ref_5
              inner join students3 as ref_6
                left join students3 as ref_7
                  right join students as ref_8
                  on (ref_7.student_id4 = ref_8.student_id )
                on (ref_4.student_id4 is not NULL)
              on (((ref_8.student_id2 &&
-- 79854224
 ref_8.student_id2) 
                    or (ref_2.xxxxxxxx is not NULL)) 
                  or (((1<>1)) 
                    and ((1<>1))))
          where ref_7.student_id4 >
-- 560130791
 ref_0.xxxxxxxx)) as subq_0
where (select xxxxxxxx from students3)
     LIKE
-- 719824015
 case when subq_0.c1 <=
-- 2106356264
 subq_0.c2 then VALUES
-- 1232549909
(
      subq_0.c7) else VALUES
-- 1232549909
(
      subq_0.c7) end
    