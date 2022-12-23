select  
  subq_0.c4 as c0, 
  subq_0.c4 as c1, 
  subq_0.c4 as c2, 
  FORMAT
-- 1899542553
(
    subq_0.c4,
    subq_0.c3) as c3, 
  subq_0.c3 as c4, 
  subq_0.c2 as c5, 
  (select ttt from students3)
     as c6, 
  subq_0.c1 as c7
from 
  (select  
        ref_2.student_id4 as c0, 
        87 as c1, 
        ref_5.student_id2 as c2, 
        VALUES
-- 2070199088
(
          ref_2.student_id4) as c3, 
        ref_3.student_id4 as c4
      from 
        students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id3 LIKE
-- 2416949
 ref_0.student_id)
            left join students3 as ref_2
                right join students3 as ref_3
                on (ref_3.ttt is NULL)
              inner join students3 as ref_4
              on (ref_2.xxxxxxxx OR
-- 1541027284
 ref_4.ttt)
            on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
          inner join students as ref_5
          on (ref_0.student_id = ref_5.student_id )
      where ref_1.ttt ||
-- 76593093
 ref_5.student_id3) as subq_0
where nullif(case when (1=1) then encode
-- 53404949
(
        nullif(null,
          ATAN2
-- 1446648412
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c3)),
        subq_0.c3) else encode
-- 53404949
(
        nullif(null,
          ATAN2
-- 1446648412
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c3)),
        subq_0.c3) end
      ,
    coalesce(coalesce(coalesce(case when (select xxxxxxxx from students3)
                 ||
-- 1910300925
 null then null else null end
            ,
          (select xxxxxxxx from students3)
            ),
        (select xxxxxxxx from students3)
          ),
      (select xxxxxxxx from students3)
        )) >=
-- 1415505363
 RIGHT
-- 1037412975
(
    subq_0.c1,
    subq_0.c4)