select  
  subq_3.c1 as c0, 
  ref_6.student_id as c1, 
  ref_6.student_id2 as c2, 
  ref_10.student_id4 as c3
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.student_id4 as c2, 
            ref_0.student_id4 as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.student_id4 as c6, 
            ref_0.student_id4 as c7, 
            69 as c8, 
            ref_0.ttt as c9, 
            ref_0.student_id4 as c10
          from 
            students3 as ref_0
          where (((EXISTS (
                  select  
                      ref_1.student_id4 as c0
                    from 
                      students3 as ref_1
                    where ref_1.ttt /
-- 1408492692
 ref_0.ttt)) 
                and (EXISTS (
                  select distinct 
                      ref_0.ttt as c0, 
                      ref_0.xxxxxxxx as c1, 
                      ref_0.student_id4 as c2, 
                      ref_2.student_id4 as c3, 
                      ref_2.xxxxxxxx as c4
                    from 
                      students3 as ref_2
                    where (1=1)))) 
              or (ref_0.ttt is NULL)) 
            or ((select ttt from students3)
                 LIKE
-- 1563731245
 ref_0.xxxxxxxx)) as subq_0
      inner join (select  
            ref_3.student_id4 as c0, 
            ref_3.student_id4 as c1, 
            ref_3.student_id4 as c2, 
            (select student_id4 from students3)
               as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_4.student_id3 as c5, 
            ref_3.xxxxxxxx as c6, 
            ref_4.student_id3 as c7, 
            ref_3.ttt as c8
          from 
            students3 as ref_3
              right join students as ref_4
              on (ref_3.ttt &&
-- 456959710
 ref_3.xxxxxxxx)
          where ref_3.ttt ^
-- 804798971
 ref_3.ttt) as subq_1
      on ((subq_0.c6 >
-- 1883016110
 (select student_id4 from students3)
              ) 
          or ((1=1)))
    inner join (select  
            ref_5.student_id2 as c0, 
            (select student_id from students)
               as c1, 
            (select ttt from students3)
               as c2, 
            ref_5.student_id3 as c3, 
            ref_5.student_id as c4
          from 
            students as ref_5
          where null ^
-- 804798971
 null) as subq_2
      left join students as ref_6
        inner join (select  
                ref_7.student_id4 as c0, 
                ref_7.ttt as c1, 
                ref_7.xxxxxxxx as c2, 
                ref_7.student_id4 as c3
              from 
                students3 as ref_7
              where ref_7.ttt LIKE
-- 752027138
 ref_7.ttt) as subq_3
          inner join students3 as ref_8
            right join students3 as ref_9
              inner join students3 as ref_10
              on ((ref_9.ttt is NULL) 
                  or (ref_10.xxxxxxxx MOD
-- 799838280
 ref_10.ttt))
            on (ref_10.ttt LIKE
-- 752027138
 ref_9.ttt)
          on (subq_3.c0 = ref_10.student_id4 )
        on (ref_6.student_id2 = ref_10.student_id4 )
      on (subq_2.c3 = ref_8.student_id4 )
    on (subq_0.c0 &
-- 175453149
 VALUES
-- 943639044
(
          ref_8.ttt))
where ELT
-- 263163351
(
    subq_2.c1,
    subq_0.c6) <>
-- 141056561
 subq_3.c1