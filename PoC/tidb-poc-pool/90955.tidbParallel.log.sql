select  
  case when (EXISTS (
        select  
            ref_7.student_id3 as c0, 
            ref_7.student_id3 as c1, 
            subq_0.c1 as c2, 
            subq_0.c3 as c3, 
            subq_0.c3 as c4, 
            ref_7.student_id as c5, 
            subq_0.c1 as c6, 
            (select student_id4 from students3)
               as c7, 
            ref_7.student_id3 as c8, 
            ref_7.student_id3 as c9, 
            subq_0.c0 as c10, 
            ref_7.student_id2 as c11, 
            ref_7.student_id3 as c12, 
            subq_0.c2 as c13
          from 
            students as ref_7
          where (select xxxxxxxx from students3)
               /
-- 273683402
 subq_0.c1)) 
      or (subq_0.c2 <=
-- 905890241
 case when subq_0.c3 /
-- 898955126
 subq_0.c3 then subq_0.c1 else subq_0.c1 end
          ) then subq_0.c1 else subq_0.c1 end
     as c0, 
  subq_0.c3 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  subq_0.c2 as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  case when (select xxxxxxxx from students3)
         XOR
-- 122384560
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c7, 
  subq_0.c0 as c8, 
  subq_0.c1 as c9
from 
  (select  
        ref_2.ttt as c0, 
        ref_1.ttt as c1, 
        ref_1.student_id4 as c2, 
        (select ttt from students3)
           as c3
      from 
        students as ref_0
          inner join students3 as ref_1
            left join students3 as ref_2
                inner join students as ref_3
                  right join students3 as ref_4
                  on (ref_4.xxxxxxxx <>
-- 1706928570
 ref_4.ttt)
                on (ref_4.student_id4 >=
-- 1345815918
 ref_2.student_id4)
              inner join students3 as ref_5
                left join students3 as ref_6
                on (7 is NULL)
              on (ref_6.ttt is NULL)
            on (ref_1.ttt <
-- 1166334445
 ref_5.xxxxxxxx)
          on (ref_6.xxxxxxxx ||
-- 1299665654
 ref_4.xxxxxxxx)
      where ref_6.ttt %
-- 1016685695
 VALUES
-- 449338207
(
          ref_5.xxxxxxxx)) as subq_0
where subq_0.c2 OR
-- 1861426567
 coalesce(subq_0.c2,
    subq_0.c2)