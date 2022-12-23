select  
  subq_1.c1 as c0
from 
  (select  
        case when EXISTS (
            select  
                subq_0.c0 as c0
              from 
                students as ref_3
              where subq_0.c0 |
-- 497536546
 null) then 83 else 83 end
           as c0, 
        rtrim
-- 1356289697
(
          null) as c1, 
        subq_0.c0 as c2, 
        5 as c3, 
        st_distance
-- 1341133276
(
          subq_0.c0,
          (select xxxxxxxx from students3)
            ) as c4
      from 
        (select  
              (select student_id3 from students)
                 as c0
            from 
              students3 as ref_0
                right join students as ref_1
                on ((1=1))
            where (ref_0.xxxxxxxx &
-- 230001234
 ref_0.student_id4) 
              and (((ref_0.ttt >
-- 1873618444
 ref_0.xxxxxxxx) 
                  and (EXISTS (
                    select  
                        ref_1.student_id as c0, 
                        ref_2.student_id as c1, 
                        75 as c2, 
                        ref_2.student_id3 as c3, 
                        ref_2.student_id as c4, 
                        ref_2.student_id as c5, 
                        ref_1.student_id3 as c6
                      from 
                        students as ref_2
                      where (ref_0.xxxxxxxx <
-- 1146994610
 ref_0.ttt) 
                        or ((1=1))))) 
                and (ref_0.xxxxxxxx XOR
-- 1637846072
 ref_0.xxxxxxxx))) as subq_0
      where case when subq_0.c0 *
-- 133320547
 67 then st_intersection
-- 492702494
(
            subq_0.c0,
            (select ttt from students3)
              ) else st_intersection
-- 492702494
(
            subq_0.c0,
            (select ttt from students3)
              ) end
           LIKE
-- 881026145
 subq_0.c0) as subq_1
where nullif(nullif(case when subq_1.c2 is not NULL then null else null end
        ,
      null),
    null) MOD
-- 412266796
 null