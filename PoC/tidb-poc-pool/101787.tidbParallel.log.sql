select  
  subq_0.c3 as c0, 
  ref_3.student_id3 as c1, 
  coalesce(subq_0.c3,
    ref_3.student_id2) as c2, 
  35 as c3, 
  ref_3.student_id2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  case when ref_3.student_id is not NULL then subq_0.c2 else subq_0.c2 end
     as c8, 
  subq_0.c3 as c9
from 
  (select  
          case when ref_1.xxxxxxxx ^
-- 1984852277
 ref_0.student_id2 then ref_2.student_id3 else ref_2.student_id3 end
             as c0, 
          ref_2.student_id3 as c1, 
          ref_1.student_id4 as c2, 
          ref_0.student_id2 as c3, 
          ref_1.ttt as c4
        from 
          students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id <
-- 282557851
 ref_1.ttt)
            inner join students as ref_2
            on (((ref_1.ttt is NULL) 
                  and (((1=1)) 
                    or ((ref_0.student_id3 is NULL) 
                      and (ref_2.student_id &&
-- 299799939
 ref_1.xxxxxxxx)))) 
                or (ref_1.student_id4 OR
-- 991074857
 ref_1.xxxxxxxx))
        where 76 &
-- 861680145
 ref_1.xxxxxxxx) as subq_0
    right join students as ref_3
    on ((1=1))
where case when subq_0.c4 <>
-- 618707099
 VALUES
-- 108603611
(
        subq_0.c4) then case when (1=1) then null else null end
       else case when (1=1) then null else null end
       end
     ||
-- 671210637
 ref_3.student_id3