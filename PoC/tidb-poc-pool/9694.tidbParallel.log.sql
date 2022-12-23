select  
  ref_1.ttt as c0, 
  ref_2.xxxxxxxx as c1
from 
  students as ref_0
        inner join students3 as ref_1
        on (ref_1.ttt &
-- 768670778
 ref_0.student_id)
      right join students3 as ref_2
        right join students3 as ref_3
          inner join (select  
                ref_4.student_id2 as c0
              from 
                students as ref_4
              where null ||
-- 1583176316
 (select xxxxxxxx from students3)
                  ) as subq_0
          on ((select xxxxxxxx from students3)
                 >
-- 1501533450
 ref_3.xxxxxxxx)
        on ((1<>1))
      on (((ref_1.ttt LIKE
-- 1339414910
 subq_0.c0) 
            or (EXISTS (
              select  
                  32 as c0, 
                  ref_2.ttt as c1, 
                  ref_2.ttt as c2, 
                  subq_0.c0 as c3, 
                  ref_0.student_id as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6, 
                  ref_3.ttt as c7, 
                  ref_0.student_id3 as c8, 
                  42 as c9
                from 
                  students3 as ref_5
                where ref_3.student_id4 is NULL))) 
          and (ref_1.ttt MOD
-- 214403805
 ref_1.ttt))
    right join (select  
            ref_6.xxxxxxxx as c0, 
            ref_8.student_id2 as c1, 
            ref_9.ttt as c2, 
            ref_9.student_id4 as c3, 
            ref_6.ttt as c4, 
            ref_6.ttt as c5, 
            ref_9.student_id4 as c6, 
            ref_7.student_id3 as c7, 
            ref_9.student_id4 as c8, 
            ref_9.ttt as c9
          from 
            students3 as ref_6
                inner join students as ref_7
                  inner join students as ref_8
                  on ((select student_id2 from students)
                         is NULL)
                on (ref_6.student_id4 = ref_7.student_id )
              inner join students3 as ref_9
              on (ref_6.ttt !=
-- 676662454
 ref_7.student_id)
          where ref_9.xxxxxxxx <
-- 776086290
 ref_9.ttt) as subq_1
      inner join (select  
            (select student_id2 from students)
               as c0, 
            ref_10.student_id as c1, 
            ref_10.student_id2 as c2, 
            ref_11.student_id3 as c3, 
            (select student_id2 from students)
               as c4, 
            ref_10.student_id as c5, 
            ref_11.student_id as c6, 
            ref_10.student_id as c7, 
            ref_11.student_id2 as c8
          from 
            students as ref_10
              right join students as ref_11
              on ((1<>1))
          where (EXISTS (
              select  
                  ref_10.student_id2 as c0, 
                  ref_10.student_id as c1, 
                  ref_12.student_id2 as c2, 
                  ref_10.student_id2 as c3, 
                  ref_10.student_id as c4, 
                  ref_12.student_id as c5, 
                  ref_11.student_id2 as c6
                from 
                  students as ref_12
                where null XOR
-- 788682184
 (select xxxxxxxx from students3)
                    )) 
            and ((1<>1))) as subq_2
      on (subq_1.c6 is NULL)
    on (ref_1.ttt = subq_1.c2 )
where (subq_2.c6 |
-- 401128545
 case when subq_1.c3 =
-- 891667319
 ref_0.student_id2 then VALUES
-- 372005485
(
        ref_0.student_id3) else VALUES
-- 372005485
(
        ref_0.student_id3) end
      ) 
  and (subq_1.c0 >
-- 1501533450
 ref_3.xxxxxxxx)