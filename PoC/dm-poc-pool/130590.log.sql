select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  49 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5, 
  subq_0.c2 as c6, 
  60 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c2 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  subq_0.c1 as c13, 
  cast(coalesce(case when (subq_0.c2 <=
-- 719885386
 subq_0.c1) 
        and (((select student_id4 from students3)
               is not NULL) 
          and (subq_0.c2 <=
-- 719885386
 subq_0.c2)) then (select student_id3 from students)
         else (select student_id3 from students)
         end
      ,
    subq_0.c0) as INT) as c14, 
  subq_0.c0 as c15, 
  subq_0.c1 as c16, 
  100 as c17, 
  subq_0.c0 as c18, 
  subq_0.c1 as c19, 
  subq_0.c2 as c20, 
  LTRIM
-- 1642548899
(
    cast(case when subq_0.c0 ==
-- 1189641421
 subq_0.c0 then REPLICATE
-- 201690613
(
        cast(case when subq_0.c2 <
-- 424238335
 subq_0.c1 then cast(null as TEXT) else cast(null as TEXT) end
           as TEXT),
        cast(subq_0.c2 as INT)) else REPLICATE
-- 201690613
(
        cast(case when subq_0.c2 <
-- 424238335
 subq_0.c1 then cast(null as TEXT) else cast(null as TEXT) end
           as TEXT),
        cast(subq_0.c2 as INT)) end
       as TEXT),
    cast(cast(null as TEXT) as TEXT)) as c21, 
  TRUNCATE
-- 400000569
(
    cast(subq_0.c1 as INT)) as c22, 
  subq_0.c1 as c23, 
  subq_0.c2 as c24, 
  subq_0.c1 as c25
from 
  (select  
        ref_3.student_id3 as c0, 
        56 as c1, 
        ref_2.student_id2 as c2
      from 
        students3 as ref_0
          right join students3 as ref_1
            inner join students as ref_2
                inner join students as ref_3
                  inner join students as ref_4
                  on (ref_3.student_id = ref_4.student_id )
                on (ref_3.student_id3 =
-- 596516649
 ref_4.student_id)
              inner join students as ref_5
              on (ref_3.student_id2 = ref_5.student_id )
            on ((1<>1))
          on (ref_0.student_id4 = ref_2.student_id )
      where 13 <=
-- 719885386
 ref_1.student_id4) as subq_0
where (subq_0.c2 is not NULL) 
  or (subq_0.c0 =
-- 596516649
 13)