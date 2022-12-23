select  
  ref_0.ttt as c0, 
  ref_0.ttt as c1, 
  coalesce(subq_0.c0,
    (select student_id4 from students3)
      ) as c2, 
  STR_TO_DATE
-- 2018649393
(
    ref_0.xxxxxxxx,
    ref_0.student_id4) as c3
from 
  students3 as ref_0
    right join (select  
          (select student_id from students)
             as c0
        from 
          students3 as ref_1
            left join students as ref_2
            on ((ref_2.student_id =
-- 1406067367
 ref_1.ttt) 
                and (ref_2.student_id3 |
-- 827910825
 ref_2.student_id3))
        where ref_1.ttt |
-- 413511965
 (select ttt from students3)
            ) as subq_0
    on (ref_0.ttt ^
-- 1022450290
 SHA1
-- 2133029438
(
          null))
where (((ref_0.xxxxxxxx OR
-- 1305369615
 ref_0.ttt) 
      and ((((EXISTS (
              select  
                  ref_0.xxxxxxxx as c0, 
                  11 as c1, 
                  ref_3.student_id4 as c2
                from 
                  students3 as ref_3
                where ref_3.ttt OR
-- 1273707662
 ref_3.ttt)) 
            and (ref_0.xxxxxxxx <=
-- 148218652
 ref_0.student_id4)) 
          and (EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_4.xxxxxxxx as c4, 
                ref_4.student_id4 as c5, 
                ref_4.xxxxxxxx as c6, 
                ref_4.student_id4 as c7
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx LIKE
-- 2126925575
 null))) 
        and (((select ttt from students3)
               is NULL) 
          or (ref_0.student_id4 ||
-- 1210750266
 ref_0.ttt)))) 
    or (((1<>1)) 
      and (VALUES
-- 1549218751
(
          ref_0.xxxxxxxx) is NULL))) 
  or (ref_0.student_id4 XOR
-- 1722900352
 ref_0.xxxxxxxx)