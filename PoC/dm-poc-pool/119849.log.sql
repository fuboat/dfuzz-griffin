select  
  subq_0.c1 as c0, 
  subq_1.c4 as c1, 
  subq_1.c2 as c2, 
  case when (1<>1) then ExtractValue
-- 602360709
(
      cast(ref_0.student_id2 as TEXT),
      cast(subq_0.c0 as TEXT)) else ExtractValue
-- 602360709
(
      cast(ref_0.student_id2 as TEXT),
      cast(subq_0.c0 as TEXT)) end
     as c3
from 
  students as ref_0
    right join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id2 as c1
          from 
            students as ref_1
          where ref_1.student_id is not NULL) as subq_0
      left join (select  
            ref_2.student_id as c0, 
            11 as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id as c3, 
            ref_3.student_id2 as c4, 
            ref_2.student_id2 as c5
          from 
            students as ref_2
              inner join students as ref_3
                right join students as ref_4
                on (ref_4.student_id >=
-- 1651459982
 ref_3.student_id)
              on (ref_2.student_id >
-- 1511648237
 ref_2.student_id)
          where (1<>1)) as subq_1
      on (subq_1.c3 LIKE
-- 1982050228
 subq_1.c2)
    on (ref_0.student_id <>
-- 1376041088
 ref_0.student_id)
where ((ref_0.student_id is NULL) 
    or ((select student_id2 from students)
         is not NULL)) 
  or (((select student_id2 from students)
         is NULL) 
    or (EXISTS (
      select  
          ref_5.student_id2 as c0
        from 
          students as ref_5
        where subq_1.c2 >=
-- 1651459982
 ref_0.student_id)))