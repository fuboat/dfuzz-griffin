select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  (select ttt from students3)
     as c2
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_1.student_id as c1, 
        case when (1<>1) then ref_1.student_id else ref_1.student_id end
           as c2, 
        ref_0.ttt as c3
      from 
        students3 as ref_0
          left join students as ref_1
          on ((1<>1))
      where ref_0.ttt is NULL) as subq_0
where ((((((1<>1)) 
          and (subq_0.c3 AND
-- 1065261921
 subq_0.c2)) 
        and (subq_0.c0 &&
-- 2011261157
 subq_0.c0)) 
      and (EXISTS (
        select  
            ref_3.student_id3 as c0, 
            ref_2.ttt as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_2.student_id4 as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_3.student_id3 as c5, 
            ref_3.student_id3 as c6
          from 
            students3 as ref_2
              left join students as ref_3
              on (ref_2.student_id4 = ref_3.student_id )
          where (ref_2.xxxxxxxx ||
-- 189577091
 ref_3.student_id3) 
            or ((select xxxxxxxx from students3)
                 is NULL)))) 
    or (json_valid
-- 431520092
(
        subq_0.c1) &&
-- 935871402
 VALUES
-- 584350766
(
        subq_0.c0))) 
  or (subq_0.c0 is NULL)