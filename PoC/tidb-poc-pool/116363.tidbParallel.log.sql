select  
  subq_1.c2 as c0, 
  subq_1.c3 as c1, 
  subq_1.c1 as c2, 
  subq_2.c3 as c3, 
  subq_1.c3 as c4, 
  subq_2.c0 as c5, 
  subq_1.c3 as c6, 
  subq_2.c3 as c7, 
  case when subq_1.c3 AND
-- 87562551
 OCT
-- 1231367155
(
        subq_1.c4) then subq_2.c3 else subq_2.c3 end
     as c8, 
  subq_2.c2 as c9, 
  subq_1.c4 as c10, 
  subq_1.c0 as c11, 
  subq_1.c4 as c12, 
  subq_1.c2 as c13, 
  subq_1.c2 as c14, 
  subq_1.c0 as c15, 
  (select xxxxxxxx from students3)
     as c16, 
  (select student_id3 from students)
     as c17, 
  (select student_id3 from students)
     as c18, 
  coalesce(subq_1.c5,
    subq_2.c2) as c19
from 
  (select  
          subq_0.c10 as c0, 
          subq_0.c7 as c1, 
          74 as c2, 
          subq_0.c4 as c3, 
          subq_0.c5 as c4, 
          subq_0.c7 as c5
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.ttt as c2, 
                ref_0.student_id4 as c3, 
                (select ttt from students3)
                   as c4, 
                ref_0.student_id4 as c5, 
                (select student_id3 from students)
                   as c6, 
                ref_0.student_id4 as c7, 
                ref_0.ttt as c8, 
                ref_0.ttt as c9, 
                ref_0.ttt as c10, 
                ref_0.student_id4 as c11
              from 
                students3 as ref_0
              where ref_0.student_id4 OR
-- 2131390628
 ref_0.ttt) as subq_0
        where ((subq_0.c6 is not NULL) 
            or (subq_0.c0 %
-- 872779705
 subq_0.c0)) 
          and ((subq_0.c9 %
-- 177149193
 subq_0.c10) 
            and ((subq_0.c3 >
-- 1998586652
 subq_0.c4) 
              or (subq_0.c7 is not NULL)))) as subq_1
    right join (select  
          ref_3.student_id3 as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id3 as c2, 
          ref_2.student_id as c3
        from 
          students3 as ref_1
              inner join students as ref_2
              on (ref_1.xxxxxxxx &
-- 1819544518
 ref_1.ttt)
            right join students as ref_3
            on ((((select xxxxxxxx from students3)
                       <=
-- 1706928570
 ref_1.xxxxxxxx) 
                  or ((select ttt from students3)
                       <>
-- 226510302
 ref_1.xxxxxxxx)) 
                or (ref_1.xxxxxxxx <>
-- 1193023162
 (select student_id4 from students3)
                    ))
        where (1<>1)) as subq_2
    on (null XOR
-- 413449354
 (select xxxxxxxx from students3)
          )
where (subq_2.c3 is not NULL) 
  and (VALUES
-- 1520764736
(
      subq_1.c3) MOD
-- 2045108916
 subq_1.c1)