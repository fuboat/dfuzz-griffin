select  
  ref_5.student_id as c0
from 
  (select  
          (select student_id3 from students)
             as c0, 
          ref_2.student_id4 as c1, 
          ref_4.student_id4 as c2, 
          ref_3.student_id as c3, 
          84 as c4, 
          ref_4.xxxxxxxx as c5
        from 
          students3 as ref_0
                left join students3 as ref_1
                on (ref_1.student_id4 LIKE
-- 1113502215
 ref_1.student_id4)
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_3.student_id *
-- 439493451
 ref_3.student_id2)
              on (ref_1.student_id4 = ref_3.student_id )
            left join students3 as ref_4
            on (ref_4.student_id4 <>
-- 1876855542
 ref_4.xxxxxxxx)
        where ref_0.student_id4 is not NULL) as subq_0
    left join students as ref_5
    on (case when ((subq_0.c5 !=
-- 1801979802
 subq_0.c5) 
              and (((1<>1)) 
                and (ref_5.student_id <=
-- 1473442062
 subq_0.c5))) 
            or (((select ttt from students3)
                   MOD
-- 1402961682
 ref_5.student_id3) 
              or ((select student_id2 from students)
                   is not NULL)) then case when null LIKE
-- 669908538
 subq_0.c5 then null else null end
             else case when null LIKE
-- 669908538
 subq_0.c5 then null else null end
             end
           &
-- 760313750
 null)
where VALUES
-- 893920964
(
    subq_0.c2) !=
-- 596516649
 subq_0.c5