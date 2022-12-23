select  
  (select student_id2 from students)
     as c0, 
  (select student_id4 from students3)
     as c1, 
  case when EXISTS (
      select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_3.ttt as c1, 
          subq_0.c2 as c2, 
          ref_3.ttt as c3, 
          IFNULL
-- 175079540
(
            ref_3.ttt,
            ref_4.ttt) as c4
        from 
          students3 as ref_4
        where subq_0.c7 >=
-- 1070196444
 ref_3.ttt) then subq_0.c0 else subq_0.c0 end
     as c2, 
  subq_0.c2 as c3, 
  subq_0.c5 as c4, 
  ref_3.ttt as c5
from 
  (select  
          ref_2.student_id3 as c0, 
          ref_1.student_id2 as c1, 
          ref_0.xxxxxxxx as c2, 
          63 as c3, 
          (select student_id from students)
             as c4, 
          ref_1.student_id2 as c5, 
          ref_2.student_id as c6, 
          ref_2.student_id as c7
        from 
          students3 as ref_0
            left join students as ref_1
              inner join students as ref_2
              on (((select ttt from students3)
                       OR
-- 2134627803
 null) 
                  and (ref_2.student_id MOD
-- 1377160374
 null))
            on ((1=1))
        where ref_2.student_id is NULL) as subq_0
    right join students3 as ref_3
    on (ref_3.xxxxxxxx !=
-- 240094112
 subq_0.c5)
where ((((atan
-- 1626186952
(
            ref_3.ttt,
            (select xxxxxxxx from students3)
              ) <
-- 501797827
 ref_3.xxxxxxxx) 
        and (ref_3.ttt /
-- 350091751
 null)) 
      and (ref_3.ttt ^
-- 790104068
 LEAST
-- 1632163438
(
          subq_0.c6,
          subq_0.c2))) 
    or (ref_3.ttt =
-- 1340051498
 ref_3.xxxxxxxx)) 
  or (VALUES
-- 366117195
(
      ref_3.ttt) |
-- 2038531336
 (select student_id4 from students3)
      )