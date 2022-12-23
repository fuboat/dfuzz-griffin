select  
  ref_6.student_id4 as c0, 
  subq_1.c2 as c1, 
  ref_1.student_id2 as c2, 
  subq_1.c0 as c3, 
  case when (select xxxxxxxx from students3)
         |
-- 1536211511
 37 then ref_4.ttt else ref_4.ttt end
     as c4, 
  ref_7.student_id2 as c5, 
  ref_5.ttt as c6, 
  ref_4.xxxxxxxx as c7, 
  coalesce(ref_6.ttt,
    ref_5.ttt) as c8, 
  subq_1.c1 as c9, 
  ref_1.student_id2 as c10, 
  ref_4.xxxxxxxx as c11, 
  ref_7.student_id as c12, 
  ref_5.student_id4 as c13, 
  case when ((ref_5.ttt /
-- 1727814163
 ref_6.student_id4) 
        or (ref_4.xxxxxxxx /
-- 915159362
 subq_1.c3)) 
      and ((case when EXISTS (
              select  
                  68 as c0, 
                  ref_2.student_id2 as c1, 
                  ref_3.xxxxxxxx as c2, 
                  26 as c3
                from 
                  students3 as ref_8
                where ref_4.xxxxxxxx &&
-- 2112811955
 ref_4.ttt) then ref_3.ttt else ref_3.ttt end
             &
-- 673662426
 ref_6.ttt) 
        and ((1=1))) then subq_1.c2 else subq_1.c2 end
     as c14
from 
  (select  
          subq_0.c0 as c0, 
          31 as c1, 
          (select student_id4 from students3)
             as c2, 
          subq_0.c7 as c3
        from 
          (select  
                (select student_id2 from students)
                   as c0, 
                ref_0.student_id4 as c1, 
                ref_0.student_id4 as c2, 
                ref_0.ttt as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.xxxxxxxx as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_0.xxxxxxxx as c7, 
                ref_0.ttt as c8
              from 
                students3 as ref_0
              where null !=
-- 865289692
 ref_0.student_id4) as subq_0
        where (subq_0.c6 |
-- 1149768189
 subq_0.c5) 
          or (subq_0.c7 *
-- 1808471606
 subq_0.c8)) as subq_1
    inner join students as ref_1
          inner join students as ref_2
              right join students3 as ref_3
              on (ref_3.ttt <=
-- 1906980054
 ref_3.xxxxxxxx)
            right join students3 as ref_4
              inner join students3 as ref_5
              on (ref_5.xxxxxxxx <
-- 1265274425
 ref_4.student_id4)
            on (ref_4.student_id4 !=
-- 45205622
 ref_4.student_id4)
          on (ref_4.xxxxxxxx is not NULL)
        left join students3 as ref_6
        on (ref_1.student_id %
-- 49259661
 ref_6.ttt)
      inner join students as ref_7
      on ((null XOR
-- 1134657485
 ref_4.xxxxxxxx) 
          or (76 !=
-- 1241885627
 ref_5.xxxxxxxx))
    on (ref_4.xxxxxxxx <
-- 1405953410
 ref_3.xxxxxxxx)
where VALUES
-- 1323030691
(
    ref_4.xxxxxxxx) OR
-- 714420406
 ref_5.ttt