select  
  subq_2.c1 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          case when null >=
-- 1083651148
 (select xxxxxxxx from students3)
                 then ref_0.student_id3 else ref_0.student_id3 end
             as c2, 
          (select student_id2 from students)
             as c3
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_2.xxxxxxxx as c0, 
              ref_2.student_id4 as c1, 
              ref_0.student_id2 as c2, 
              ref_0.student_id as c3, 
              ref_2.student_id4 as c4
            from 
              students as ref_1
                inner join students3 as ref_2
                on (EXISTS (
                    select  
                        ref_2.student_id4 as c0, 
                        ref_3.student_id3 as c1, 
                        ref_1.student_id3 as c2, 
                        ref_3.student_id2 as c3, 
                        (select student_id2 from students)
                           as c4
                      from 
                        students as ref_3
                      where ref_2.student_id4 is NULL))
            where (ref_2.ttt >=
-- 1083651148
 ref_2.xxxxxxxx) 
              or (ref_2.xxxxxxxx /
-- 546500941
 ref_1.student_id3))) as subq_0
    right join (select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          45 as c2, 
          subq_1.c0 as c3, 
          subq_1.c0 as c4, 
          subq_1.c0 as c5, 
          subq_1.c0 as c6, 
          subq_1.c0 as c7, 
          subq_1.c0 as c8, 
          subq_1.c0 as c9, 
          (select ttt from students3)
             as c10, 
          subq_1.c0 as c11, 
          subq_1.c0 as c12, 
          subq_1.c0 as c13, 
          subq_1.c0 as c14, 
          subq_1.c0 as c15
        from 
          (select  
                ref_4.student_id as c0
              from 
                students as ref_4
              where (select xxxxxxxx from students3)
                   ||
-- 1516260054
 52) as subq_1
        where null XOR
-- 1460097567
 subq_1.c0) as subq_2
    on (subq_2.c15 is NULL)
where case when ((EXISTS (
          select  
              subq_2.c5 as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              subq_0.c0 as c2, 
              subq_2.c2 as c3, 
              ref_5.student_id3 as c4, 
              ref_5.student_id as c5, 
              subq_0.c2 as c6, 
              ref_6.student_id as c7, 
              subq_2.c12 as c8, 
              subq_0.c2 as c9, 
              subq_0.c0 as c10, 
              subq_2.c3 as c11
            from 
              students as ref_5
                left join students as ref_6
                on ((subq_2.c10 <>
-- 2141416429
 subq_2.c10) 
                    or ((1<>1)))
            where (1<>1))) 
        and ((subq_0.c0 is NULL) 
          or ((select xxxxxxxx from students3)
               OR
-- 1443908254
 (select xxxxxxxx from students3)
              ))) 
      and (subq_0.c3 *
-- 65767522
 VALUES
-- 1499833713
(
          subq_2.c10)) then bit_length
-- 364131151
(
      (select xxxxxxxx from students3)
        ) else bit_length
-- 364131151
(
      (select xxxxxxxx from students3)
        ) end
     *
-- 1991516270
 case when (1<>1) then FROM_DAYS
-- 1279991182
(
      subq_2.c10) else FROM_DAYS
-- 1279991182
(
      subq_2.c10) end
    