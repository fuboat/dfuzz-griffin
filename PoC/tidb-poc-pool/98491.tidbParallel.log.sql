select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  coalesce(subq_0.c1,
    subq_0.c0) as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.student_id4 as c1
      from 
        students as ref_0
          inner join students3 as ref_1
            right join students3 as ref_2
            on (ref_1.ttt is NULL)
          on (ref_2.xxxxxxxx LIKE
-- 373565109
 ref_0.student_id3)
      where ref_1.ttt =
-- 1118791958
 VALUES
-- 1004152226
(
          ref_1.student_id4)) as subq_0
where (subq_0.c0 <
-- 770477853
 case when (EXISTS (
          select  
              subq_0.c1 as c0, 
              subq_0.c0 as c1
            from 
              students as ref_3
                  left join students as ref_4
                  on ((select xxxxxxxx from students3)
                         /
-- 139671172
 (select ttt from students3)
                        )
                inner join students3 as ref_5
                  right join students3 as ref_6
                  on ((1<>1))
                on (ref_4.student_id ||
-- 1670325922
 subq_0.c0)
            where EXISTS (
              select  
                  ref_5.ttt as c0, 
                  (select student_id3 from students)
                     as c1, 
                  ref_7.student_id as c2, 
                  ref_3.student_id2 as c3, 
                  ref_4.student_id3 as c4, 
                  ref_6.student_id4 as c5, 
                  ref_4.student_id as c6, 
                  ref_3.student_id3 as c7, 
                  subq_0.c1 as c8, 
                  ref_5.ttt as c9, 
                  subq_0.c0 as c10, 
                  ref_6.xxxxxxxx as c11
                from 
                  students as ref_7
                where (ref_6.student_id4 is not NULL) 
                  and (((select student_id from students)
                         is not NULL) 
                    or (ref_5.ttt XOR
-- 1921633998
 ref_6.xxxxxxxx))))) 
        and (subq_0.c1 <>
-- 177459948
 (select xxxxxxxx from students3)
            ) then null else null end
      ) 
  and (((select xxxxxxxx from students3)
         *
-- 754975230
 nullif((select ttt from students3)
          ,
        (select ttt from students3)
          )) 
    or (subq_0.c1 /
-- 2091115381
 subq_0.c0))