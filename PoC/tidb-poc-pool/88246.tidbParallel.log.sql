select  
  subq_0.c5 as c0, 
  subq_0.c1 as c1, 
  coalesce(subq_0.c0,
    subq_0.c0) as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  SHA2
-- 1728970290
(
    subq_0.c5,
    subq_0.c0) as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7, 
  subq_0.c3 as c8, 
  subq_0.c1 as c9, 
  subq_0.c7 as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_3.ttt as c0, 
        ref_6.student_id3 as c1, 
        ref_1.student_id2 as c2, 
        ref_6.student_id2 as c3, 
        ref_1.student_id2 as c4, 
        ref_3.xxxxxxxx as c5, 
        ref_4.student_id4 as c6, 
        ref_6.student_id as c7
      from 
        students as ref_0
            inner join students as ref_1
              inner join students3 as ref_2
                left join students3 as ref_3
                on (ref_3.ttt OR
-- 1386418627
 ref_3.student_id4)
              on (ref_3.student_id4 is NULL)
            on (ref_2.ttt &
-- 1477171087
 ref_3.xxxxxxxx)
          left join students3 as ref_4
              inner join students as ref_5
              on (ref_4.xxxxxxxx XOR
-- 2069110699
 ref_5.student_id2)
            inner join students as ref_6
            on (EXISTS (
                select distinct 
                    ref_6.student_id as c0, 
                    ref_5.student_id as c1
                  from 
                    students3 as ref_7
                  where (1<>1)))
          on (ref_2.xxxxxxxx XOR
-- 1645933681
 ref_2.ttt)
      where VALUES
-- 103827878
(
          ref_5.student_id2) <>
-- 1469262009
 case when ref_3.ttt /
-- 1626276121
 ref_3.xxxxxxxx then ref_6.student_id3 else ref_6.student_id3 end
          ) as subq_0
where subq_0.c3 ^
-- 1983614030
 subq_0.c5