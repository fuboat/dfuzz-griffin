WITH 
jennifer_0 AS (select  
    case when ref_0.student_id2 <>
-- 146988668
 ref_0.student_id then subq_0.c1 else subq_0.c1 end
       as c0
  from 
    students as ref_0
      right join (select  
            ref_1.ttt as c0, 
            ref_1.student_id4 as c1, 
            ref_1.ttt as c2, 
            (select student_id4 from students3)
               as c3
          from 
            students3 as ref_1
          where ref_1.student_id4 =
-- 2126558185
 ref_1.student_id4) as subq_0
      on ((select xxxxxxxx from students3)
             MOD
-- 1777080124
 subq_0.c0)
  where (nullif(coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ),
        VALUES
-- 709248977
(
          ref_0.student_id3)) /
-- 1197882164
 case when subq_0.c2 is not NULL then ref_0.student_id else ref_0.student_id end
        ) 
    and (subq_0.c2 is not NULL))
select  
    ref_5.xxxxxxxx as c0, 
    ref_6.student_id4 as c1, 
    ref_3.student_id2 as c2, 
    (select student_id4 from students3)
       as c3
  from 
    students3 as ref_2
          inner join students as ref_3
              right join students3 as ref_4
              on (ref_3.student_id3 LIKE
-- 752027138
 ref_4.ttt)
            left join students3 as ref_5
              right join students3 as ref_6
              on (ref_5.xxxxxxxx |
-- 790104068
 ref_6.student_id4)
            on ((1=1))
          on ((((1=1)) 
                or (ref_4.xxxxxxxx ||
-- 808697565
 ref_2.xxxxxxxx)) 
              or (ref_6.ttt ||
-- 261360755
 ref_3.student_id2))
        right join (select  
              ref_7.student_id4 as c0, 
              ref_7.xxxxxxxx as c1, 
              ref_7.ttt as c2
            from 
              students3 as ref_7
            where ref_7.xxxxxxxx &
-- 526055435
 ref_7.ttt) as subq_1
        on (ref_6.xxxxxxxx is NULL)
      left join (select  
              ref_9.ttt as c0
            from 
              students as ref_8
                left join students3 as ref_9
                on (ref_8.student_id = ref_9.student_id4 )
            where ref_9.ttt ||
-- 1007378125
 ref_9.xxxxxxxx) as subq_2
        inner join jennifer_0 as ref_10
        on (subq_2.c0 *
-- 957893884
 subq_2.c0)
      on (ref_3.student_id3 &
-- 175453149
 ref_2.xxxxxxxx)
  where (case when ref_6.ttt <
-- 2002144529
 ref_6.xxxxxxxx then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
         /
-- 1585584545
 ref_2.xxxxxxxx) 
    or ((1=1))
