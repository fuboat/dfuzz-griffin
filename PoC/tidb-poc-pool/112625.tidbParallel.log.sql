select  
  subq_0.c0 as c0, 
  coalesce(subq_0.c2,
    subq_0.c0) as c1
from 
  (select  
        ref_0.student_id as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_0.student_id as c2
      from 
        students as ref_0
            inner join students3 as ref_1
            on ((1=1))
          right join students3 as ref_2
              inner join students as ref_3
              on (ref_2.xxxxxxxx AND
-- 1813977021
 ref_2.xxxxxxxx)
            left join students3 as ref_4
              right join students as ref_5
                left join students as ref_6
                on (null ^
-- 1739428453
 ref_5.student_id)
              on ((1<>1))
            on (ref_2.student_id4 = ref_5.student_id )
          on (ref_6.student_id2 <
-- 1944209701
 ref_2.ttt)
      where (ref_3.student_id MOD
-- 2039164108
 ref_2.xxxxxxxx) 
        and (ref_6.student_id3 /
-- 1734786373
 ref_4.ttt)) as subq_0
where (((1<>1)) 
    or ((case when subq_0.c2 OR
-- 662156191
 subq_0.c1 then case when (subq_0.c1 *
-- 1055798844
 null) 
              and ((select ttt from students3)
                   >=
-- 1930522878
 subq_0.c0) then null else null end
             else case when (subq_0.c1 *
-- 1055798844
 null) 
              and ((select ttt from students3)
                   >=
-- 1930522878
 subq_0.c0) then null else null end
             end
           !=
-- 2023896073
 subq_0.c2) 
      or (42 |
-- 459613805
 subq_0.c1))) 
  or (((subq_0.c1 >
-- 512731902
 VALUES
-- 222882379
(
          subq_0.c1)) 
      and (((1<>1)) 
        and ((subq_0.c2 OR
-- 1357277495
 subq_0.c2) 
          and (subq_0.c1 %
-- 1957253341
 (select ttt from students3)
              )))) 
    and (case when EXISTS (
          select  
              ref_7.xxxxxxxx as c0
            from 
              students3 as ref_7
            where (subq_0.c1 OR
-- 1368888450
 ref_7.ttt) 
              and (EXISTS (
                select  
                    ref_7.student_id4 as c0, 
                    ref_7.ttt as c1, 
                    ref_8.ttt as c2, 
                    ref_7.student_id4 as c3, 
                    subq_0.c2 as c4, 
                    ref_7.student_id4 as c5
                  from 
                    students3 as ref_8
                  where (1<>1)))) then subq_0.c1 else subq_0.c1 end
         <=
-- 1683766463
 subq_0.c1))