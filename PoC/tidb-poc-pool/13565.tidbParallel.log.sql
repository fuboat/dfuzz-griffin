select  
  subq_0.c0 as c0, 
  subq_0.c8 as c1, 
  subq_0.c15 as c2, 
  (select student_id from students)
     as c3, 
  subq_0.c9 as c4, 
  subq_0.c14 as c5, 
  subq_0.c3 as c6, 
  subq_0.c4 as c7, 
  subq_0.c15 as c8, 
  subq_0.c5 as c9, 
  PERIOD_ADD
-- 1547910616
(
    (select ttt from students3)
      ,
    case when (1=1) then JSON_EXTRACT
-- 1548312243
(
        subq_0.c3,
        subq_0.c10) else JSON_EXTRACT
-- 1548312243
(
        subq_0.c3,
        subq_0.c10) end
      ) as c10
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_3.student_id4 as c1, 
        47 as c2, 
        ref_0.student_id3 as c3, 
        ref_3.xxxxxxxx as c4, 
        ref_1.student_id3 as c5, 
        ref_1.student_id2 as c6, 
        ref_3.student_id4 as c7, 
        ref_0.student_id3 as c8, 
        (select xxxxxxxx from students3)
           as c9, 
        ref_4.student_id as c10, 
        ref_1.student_id2 as c11, 
        ref_0.student_id3 as c12, 
        ref_0.student_id3 as c13, 
        ref_1.student_id2 as c14, 
        ref_0.student_id as c15, 
        ref_3.student_id4 as c16, 
        (select student_id2 from students)
           as c17
      from 
        students as ref_0
            left join students as ref_1
            on ((null >=
-- 399031711
 (select ttt from students3)
                    ) 
                or (ref_0.student_id3 is not NULL))
          right join students as ref_2
            left join students3 as ref_3
              inner join students as ref_4
              on (EXISTS (
                  select  
                      ref_5.student_id as c0, 
                      ref_5.student_id2 as c1
                    from 
                      students as ref_5
                    where (1=1)))
            on ((1=1))
          on ((ref_2.student_id2 is NULL) 
              and (ref_3.xxxxxxxx AND
-- 1681614270
 ref_4.student_id2))
      where (ref_3.ttt OR
-- 792063497
 ref_3.xxxxxxxx) 
        and (((ref_3.ttt >=
-- 399031711
 ref_3.ttt) 
            or ((ref_3.ttt <=
-- 1153661748
 ref_3.xxxxxxxx) 
              and (ref_3.ttt XOR
-- 1418792081
 ref_1.student_id3))) 
          and (ref_3.xxxxxxxx !=
-- 2001638765
 ref_3.ttt))) as subq_0
where subq_0.c0 <>
-- 346174174
 case when case when subq_0.c4 AND
-- 1681614270
 subq_0.c10 then null else null end
         >=
-- 1620059940
 VALUES
-- 369918805
(
        subq_0.c4) then subq_0.c1 else subq_0.c1 end
    