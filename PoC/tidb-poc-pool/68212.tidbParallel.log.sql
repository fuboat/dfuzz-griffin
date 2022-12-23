select  
  subq_0.c3 as c0, 
  case when (case when subq_0.c4 XOR
-- 1983228458
 subq_0.c1 then null else null end
           <>
-- 349517445
 subq_0.c1) 
      and ((subq_0.c4 is not NULL) 
        or ((subq_0.c1 <
-- 532670688
 subq_0.c1) 
          or (subq_0.c1 %
-- 1131176229
 subq_0.c2))) then subq_0.c3 else subq_0.c3 end
     as c1, 
  case when (select xxxxxxxx from students3)
         =
-- 1253207672
 (select xxxxxxxx from students3)
         then subq_0.c3 else subq_0.c3 end
     as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  subq_0.c4 as c5, 
  subq_0.c4 as c6, 
  28 as c7
from 
  (select  
        case when (ref_0.xxxxxxxx XOR
-- 1645933681
 ref_5.xxxxxxxx) 
            and (ref_2.student_id is NULL) then ref_4.student_id4 else ref_4.student_id4 end
           as c0, 
        ref_4.ttt as c1, 
        ref_2.student_id2 as c2, 
        case when ref_5.student_id4 =
-- 1950955939
 ref_4.ttt then ref_3.student_id2 else ref_3.student_id2 end
           as c3, 
        ref_2.student_id2 as c4
      from 
        students3 as ref_0
              inner join students as ref_1
                inner join students as ref_2
                on ((ref_1.student_id2 %
-- 137806862
 null) 
                    and (null ||
-- 639806732
 null))
              on (ref_2.student_id2 &
-- 1918502651
 ref_2.student_id)
            right join students as ref_3
              left join students3 as ref_4
              on (ref_4.student_id4 >=
-- 1309383303
 ref_4.xxxxxxxx)
            on (((ref_4.ttt is NULL) 
                  and (ref_0.xxxxxxxx XOR
-- 1025533459
 ref_0.ttt)) 
                and (ref_4.xxxxxxxx <=
-- 1431419379
 ref_0.student_id4))
          left join students3 as ref_5
          on ((ref_3.student_id2 <>
-- 1704365084
 ref_0.student_id4) 
              and (ref_4.xxxxxxxx is not NULL))
      where ref_5.student_id4 &&
-- 1063958031
 ref_3.student_id) as subq_0
where (subq_0.c1 >=
-- 648031326
 VALUES
-- 63056055
(
      subq_0.c0)) 
  or (null <
-- 6939507
 subq_0.c1)