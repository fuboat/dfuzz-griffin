select  
  96 as c0
from 
  (select  
          ref_2.student_id3 as c0, 
          ref_2.student_id3 as c1
        from 
          students3 as ref_0
            inner join students as ref_1
              left join students as ref_2
              on ((ref_1.student_id2 is not NULL) 
                  or (ref_2.student_id3 is not NULL))
            on (ref_0.student_id4 = ref_1.student_id )
        where EXISTS (
          select  
              (select student_id2 from students)
                 as c0, 
              ref_0.student_id4 as c1, 
              ref_0.ttt as c2
            from 
              students as ref_3
            where ref_0.ttt <
-- 1643248721
 ref_1.student_id2)) as subq_0
    right join students as ref_4
    on (subq_0.c0 = ref_4.student_id )
where VALUES
-- 97234636
(
    ref_4.student_id2) <
-- 2006900989
 JSON_DEPTH
-- 746491616
(
    case when (1<>1) then subq_0.c1 else subq_0.c1 end
      )