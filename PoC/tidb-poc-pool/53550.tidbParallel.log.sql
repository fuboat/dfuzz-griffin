select  
  16 as c0, 
  ref_4.student_id4 as c1, 
  ref_1.student_id2 as c2, 
  ref_11.xxxxxxxx as c3, 
  ref_3.student_id4 as c4, 
  86 as c5, 
  subq_0.c1 as c6, 
  ref_2.student_id4 as c7, 
  ref_11.xxxxxxxx as c8, 
  ref_7.student_id3 as c9, 
  subq_0.c8 as c10, 
  (select student_id4 from students3)
     as c11, 
  ref_1.student_id2 as c12, 
  ref_5.student_id4 as c13, 
  ref_6.student_id4 as c14, 
  ref_2.xxxxxxxx as c15, 
  ref_11.xxxxxxxx as c16, 
  case when nullif(subq_0.c0,
        ref_7.student_id2) <
-- 159259470
 (select ttt from students3)
         then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c17
from 
  (select  
              ref_0.student_id4 as c0, 
              ref_0.student_id4 as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_0.student_id4 as c4, 
              ref_0.ttt as c5, 
              ref_0.student_id4 as c6, 
              ref_0.ttt as c7, 
              ref_0.ttt as c8
            from 
              students3 as ref_0
            where ref_0.ttt %
-- 1656478042
 ref_0.student_id4) as subq_0
        left join students as ref_1
              left join students3 as ref_2
                inner join students3 as ref_3
                on (null &
-- 610515434
 ref_2.xxxxxxxx)
              on (ref_2.xxxxxxxx |
-- 1985433483
 ref_1.student_id2)
            inner join students3 as ref_4
            on (ref_2.student_id4 is not NULL)
          right join students3 as ref_5
          on ((ref_2.xxxxxxxx <>
-- 1176911340
 ref_3.ttt) 
              or (null XOR
-- 309198987
 ref_1.student_id))
        on (subq_0.c7 <=
-- 1037127828
 ref_2.ttt)
      inner join students3 as ref_6
        right join students as ref_7
          right join students as ref_8
          on (ref_7.student_id /
-- 1476153275
 (select ttt from students3)
                )
        on (EXISTS (
            select  
                ref_7.student_id as c0
              from 
                students3 as ref_9
                  right join students3 as ref_10
                  on ((1=1))
              where ((1=1)) 
                or ((1=1))))
      on (case when (ref_8.student_id3 is NULL) 
              and (ref_1.student_id2 ^
-- 2069110699
 ref_2.ttt) then ref_5.student_id4 else ref_5.student_id4 end
             <
-- 1096689772
 subq_0.c1)
    right join students3 as ref_11
    on (ref_1.student_id2 = ref_11.student_id4 )
where VALUES
-- 1778818446
(
    subq_0.c8) /
-- 1626276121
 ref_8.student_id2