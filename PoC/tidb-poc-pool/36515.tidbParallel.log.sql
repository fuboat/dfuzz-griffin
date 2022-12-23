select  
  subq_0.c0 as c0, 
  IS_IPV6
-- 1741160450
(
    nullif(null,
      (select xxxxxxxx from students3)
        )) as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_2.student_id4 as c0
      from 
        students as ref_0
          left join students as ref_1
            inner join students3 as ref_2
                right join students3 as ref_3
                on (ref_3.xxxxxxxx AND
-- 1974806403
 ref_2.student_id4)
              inner join students as ref_4
              on (ref_3.ttt is not NULL)
            on (((ref_4.student_id %
-- 137806862
 ref_3.xxxxxxxx) 
                  and ((1<>1))) 
                and (ref_1.student_id &
-- 1411549676
 ref_3.xxxxxxxx))
          on (ref_2.xxxxxxxx ||
-- 2030449291
 ref_2.xxxxxxxx)
      where VALUES
-- 1851329519
(
          ref_1.student_id) %
-- 608413784
 ref_2.xxxxxxxx) as subq_0
where subq_0.c0 <>
-- 1856669179
 case when EXISTS (
      select  
          subq_0.c0 as c0, 
          ref_5.xxxxxxxx as c1, 
          subq_0.c0 as c2, 
          ref_5.student_id4 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6
        from 
          students3 as ref_5
        where (ref_5.ttt =
-- 1070575321
 ref_5.ttt) 
          and (ref_5.student_id4 is NULL)) then IS_IPV4_MAPPED
-- 1896073990
(
      subq_0.c0) else IS_IPV4_MAPPED
-- 1896073990
(
      subq_0.c0) end
    