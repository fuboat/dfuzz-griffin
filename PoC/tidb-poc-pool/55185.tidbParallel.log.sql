select  
  subq_1.c7 as c0, 
  case when subq_1.c5 is not NULL then FROM_UNIXTIME
-- 506983259
(
      subq_1.c6) else FROM_UNIXTIME
-- 506983259
(
      subq_1.c6) end
     as c1, 
  subq_1.c7 as c2, 
  subq_1.c0 as c3
from 
  (select  
        subq_0.c5 as c0, 
        ref_0.student_id as c1, 
        subq_0.c4 as c2, 
        subq_0.c1 as c3, 
        ref_0.student_id3 as c4, 
        subq_0.c3 as c5, 
        ref_0.student_id as c6, 
        subq_0.c3 as c7, 
        subq_0.c1 as c8, 
        subq_0.c5 as c9
      from 
        students as ref_0
          right join (select  
                ref_1.xxxxxxxx as c0, 
                ref_1.ttt as c1, 
                ref_1.ttt as c2, 
                ref_1.ttt as c3, 
                12 as c4, 
                ref_1.ttt as c5
              from 
                students3 as ref_1
              where ref_1.student_id4 is not NULL) as subq_0
          on (ref_0.student_id3 &&
-- 884211519
 ref_0.student_id)
      where case when subq_0.c0 &
-- 544840575
 subq_0.c0 then subq_0.c3 else subq_0.c3 end
           OR
-- 75993010
 subq_0.c0) as subq_1
where case when subq_1.c0 MOD
-- 772232728
 VALUES
-- 1859771896
(
        subq_1.c4) then case when PERIOD_DIFF
-- 1111311885
(
          nullif(null,
            null),
          (select student_id from students)
            ) MOD
-- 1960840507
 subq_1.c1 then case when subq_1.c6 is not NULL then case when subq_1.c0 is NULL then null else null end
           else case when subq_1.c0 is NULL then null else null end
           end
         else case when subq_1.c6 is not NULL then case when subq_1.c0 is NULL then null else null end
           else case when subq_1.c0 is NULL then null else null end
           end
         end
       else case when PERIOD_DIFF
-- 1111311885
(
          nullif(null,
            null),
          (select student_id from students)
            ) MOD
-- 1960840507
 subq_1.c1 then case when subq_1.c6 is not NULL then case when subq_1.c0 is NULL then null else null end
           else case when subq_1.c0 is NULL then null else null end
           end
         else case when subq_1.c6 is not NULL then case when subq_1.c0 is NULL then null else null end
           else case when subq_1.c0 is NULL then null else null end
           end
         end
       end
     !=
-- 1147527678
 null