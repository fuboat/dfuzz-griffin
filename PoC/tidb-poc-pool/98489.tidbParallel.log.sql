select  
  subq_2.c2 as c0, 
  MAKE_SET
-- 582513990
(
    subq_2.c5,
    ref_1.ttt) as c1, 
  subq_0.c2 as c2, 
  ref_1.ttt as c3, 
  subq_2.c10 as c4, 
  (select student_id2 from students)
     as c5, 
  subq_2.c2 as c6, 
  subq_0.c2 as c7, 
  subq_0.c0 as c8, 
  ref_1.xxxxxxxx as c9, 
  subq_2.c1 as c10
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2
          from 
            students3 as ref_0
          where ref_0.ttt =
-- 1950955939
 ref_0.xxxxxxxx) as subq_0
      left join students3 as ref_1
      on ((subq_0.c2 |
-- 586235379
 subq_0.c1) 
          or (ref_1.student_id4 !=
-- 35005211
 subq_0.c0))
    left join (select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          case when (select student_id from students)
                 XOR
-- 2037770478
 (select ttt from students3)
                 then subq_1.c0 else subq_1.c0 end
             as c2, 
          subq_1.c0 as c3, 
          subq_1.c0 as c4, 
          subq_1.c0 as c5, 
          subq_1.c0 as c6, 
          subq_1.c0 as c7, 
          subq_1.c0 as c8, 
          subq_1.c0 as c9, 
          subq_1.c0 as c10
        from 
          (select  
                ref_2.student_id2 as c0
              from 
                students as ref_2
              where ref_2.student_id2 is not NULL) as subq_1
        where (1=1)) as subq_2
    on (subq_0.c0 >=
-- 739273303
 case when (1<>1) then subq_0.c0 else subq_0.c0 end
          )
where JSON_MERGE_PRESERVE
-- 601698078
(
    ref_1.ttt,
    ref_1.ttt) OR
-- 1281830857
 VALUES
-- 1028676782
(
    ref_1.ttt)