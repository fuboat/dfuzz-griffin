select  
  case when EXISTS (
      select  
          subq_0.c1 as c0, 
          subq_1.c13 as c1, 
          subq_0.c0 as c2, 
          ref_5.student_id4 as c3, 
          75 as c4, 
          subq_1.c0 as c5, 
          subq_1.c0 as c6, 
          ref_5.ttt as c7, 
          ref_5.ttt as c8, 
          subq_0.c0 as c9, 
          subq_0.c1 as c10, 
          ref_5.xxxxxxxx as c11, 
          18 as c12, 
          subq_0.c1 as c13, 
          subq_1.c12 as c14
        from 
          students3 as ref_5
        where (select student_id from students)
             is not NULL) then subq_0.c1 else subq_0.c1 end
     as c0
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
            right join students3 as ref_1
            on ((1=1))
        where ref_1.xxxxxxxx ^
-- 2103995154
 ref_1.xxxxxxxx) as subq_0
    left join (select  
          ref_4.student_id4 as c0, 
          ref_2.student_id as c1, 
          ref_3.student_id as c2, 
          ref_2.student_id3 as c3, 
          ref_2.student_id2 as c4, 
          ref_4.xxxxxxxx as c5, 
          ref_3.student_id2 as c6, 
          (select student_id2 from students)
             as c7, 
          ref_3.student_id3 as c8, 
          power
-- 1244482226
(
            ref_4.ttt,
            ref_4.xxxxxxxx) as c9, 
          ref_3.student_id2 as c10, 
          ref_4.student_id4 as c11, 
          ref_2.student_id3 as c12, 
          72 as c13, 
          ref_3.student_id2 as c14
        from 
          students as ref_2
              inner join students as ref_3
              on (null MOD
-- 1712266541
 (select ttt from students3)
                    )
            inner join students3 as ref_4
            on (ref_2.student_id = ref_4.student_id4 )
        where ref_2.student_id is not NULL) as subq_1
    on ((subq_1.c13 |
-- 2015142536
 null) 
        or ((subq_1.c5 <>
-- 462761744
 null) 
          or ((1<>1))))
where (((select ttt from students3)
         >=
-- 621795933
 (select ttt from students3)
        ) 
    and (JSON_EXTRACT
-- 1881328713
(
        nullif(VALUES
-- 2117527977
(
            subq_1.c5),
          (select ttt from students3)
            ),
        subq_1.c12) ^
-- 1450782831
 subq_1.c4)) 
  or (subq_1.c13 is NULL)