select  
  case when subq_1.c4 <=
-- 1273911899
 subq_0.c4 then subq_0.c2 else subq_0.c2 end
     as c0, 
  least
-- 1055026196
(
    subq_1.c4,
    subq_1.c4) as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          YEARWEEK
-- 1386847845
(
            ref_0.student_id3,
            null) as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id3 as c11
        from 
          students as ref_0
        where ((ref_0.student_id >
-- 1566288819
 (select ttt from students3)
                ) 
            or ((1<>1))) 
          and (ref_0.student_id2 is not NULL)) as subq_0
    inner join (select  
          ref_1.student_id4 as c0, 
          ref_1.student_id4 as c1, 
          ref_1.ttt as c2, 
          ref_2.ttt as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_2.ttt as c5
        from 
          students3 as ref_1
            right join students3 as ref_2
            on ((1=1))
        where (ref_1.student_id4 |
-- 1021784812
 ref_2.ttt) 
          or (ref_2.xxxxxxxx /
-- 165344818
 ref_2.xxxxxxxx)) as subq_1
    on (subq_1.c2 XOR
-- 1025125849
 case when subq_0.c4 /
-- 1186452551
 subq_1.c0 then subq_0.c11 else subq_0.c11 end
          )
where VALUES
-- 1851329519
(
    subq_0.c3) >
-- 1782280524
 subq_1.c4