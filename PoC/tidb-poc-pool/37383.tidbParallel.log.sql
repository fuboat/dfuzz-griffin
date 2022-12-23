select  
  ref_3.student_id4 as c0, 
  case when (select xxxxxxxx from students3)
         &
-- 1645363444
 subq_0.c15 then coalesce(subq_1.c2,
      subq_1.c2) else coalesce(subq_1.c2,
      subq_1.c2) end
     as c1, 
  ref_8.student_id as c2, 
  ref_9.student_id as c3, 
  ref_5.student_id3 as c4, 
  ref_3.ttt as c5, 
  (select student_id from students)
     as c6, 
  ref_9.student_id as c7, 
  (select xxxxxxxx from students3)
     as c8, 
  case when null >=
-- 739314973
 ref_7.student_id3 then ref_7.student_id3 else ref_7.student_id3 end
     as c9
from 
  (select  
            ref_1.ttt as c0, 
            ref_1.student_id4 as c1, 
            ref_1.ttt as c2, 
            ref_0.student_id3 as c3, 
            ref_1.student_id4 as c4, 
            ref_0.student_id as c5, 
            (select student_id3 from students)
               as c6, 
            ref_1.xxxxxxxx as c7, 
            ref_1.ttt as c8, 
            ref_1.xxxxxxxx as c9, 
            ref_1.student_id4 as c10, 
            ref_0.student_id as c11, 
            ref_1.student_id4 as c12, 
            ref_1.xxxxxxxx as c13, 
            ref_1.ttt as c14, 
            ref_1.ttt as c15, 
            ref_1.student_id4 as c16, 
            ref_1.student_id4 as c17
          from 
            students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id3 = ref_1.student_id4 )
          where (select ttt from students3)
               <
-- 1169112570
 ref_1.student_id4) as subq_0
      inner join (select  
            ref_2.student_id as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id as c3, 
            ref_2.student_id3 as c4
          from 
            students as ref_2
          where (select ttt from students3)
               /
-- 477412137
 ref_2.student_id) as subq_1
      on (subq_0.c9 <>
-- 1143534619
 subq_1.c0)
    right join students3 as ref_3
              left join students as ref_4
                right join students as ref_5
                on ((select xxxxxxxx from students3)
                       AND
-- 1368626047
 null)
              on (ref_3.ttt &
-- 1653272447
 ref_3.xxxxxxxx)
            right join students3 as ref_6
              right join students as ref_7
              on (((select ttt from students3)
                       <>
-- 1004001690
 78) 
                  and (ref_7.student_id3 |
-- 2025094617
 ref_7.student_id2))
            on (((ref_3.ttt MOD
-- 1401751969
 ref_3.ttt) 
                  or ((select student_id4 from students3)
                       !=
-- 871157613
 ref_3.ttt)) 
                and (ref_3.ttt AND
-- 318130195
 ref_3.ttt))
          right join students as ref_8
          on ((1=1))
        inner join students as ref_9
        on (ref_6.ttt MOD
-- 541598266
 ref_6.student_id4)
      left join students as ref_10
        inner join students as ref_11
          inner join students as ref_12
          on (ref_11.student_id3 %
-- 1841091210
 (select ttt from students3)
                )
        on (ref_10.student_id = ref_11.student_id )
      on (ref_3.ttt >
-- 1713038461
 ref_7.student_id3)
    on (ref_3.ttt OR
-- 131723069
 ref_6.student_id4)
where (VALUES
-- 1702112081
(
      subq_0.c0) <>
-- 790328637
 subq_0.c15) 
  or (ref_4.student_id is NULL)