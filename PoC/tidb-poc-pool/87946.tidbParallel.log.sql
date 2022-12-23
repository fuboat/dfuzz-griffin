select distinct 
  subq_1.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  case when ((subq_0.c0 !=
-- 596516649
 subq_0.c1) 
        and ((subq_1.c7 |
-- 40610537
 subq_0.c0) 
          or (((subq_0.c0 >
-- 1389867269
 subq_0.c2) 
              and (subq_0.c2 is NULL)) 
            or (95 ||
-- 345367818
 subq_1.c7)))) 
      and (subq_0.c0 MOD
-- 328298285
 subq_0.c0) then case when (1<>1) then subq_0.c2 else subq_0.c2 end
       else case when (1<>1) then subq_0.c2 else subq_0.c2 end
       end
     as c3
from 
  (select  
          ref_2.ttt as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_4.student_id4 as c2
        from 
          students as ref_0
                right join students as ref_1
                on ((select ttt from students3)
                       >
-- 1389867269
 ref_0.student_id2)
              inner join students3 as ref_2
              on (ref_0.student_id2 AND
-- 1775473788
 ref_1.student_id2)
            left join students3 as ref_3
              right join students3 as ref_4
                inner join students as ref_5
                on (ref_4.xxxxxxxx is NULL)
              on ((1=1))
            on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
        where ref_2.ttt =
-- 387451659
 ref_2.xxxxxxxx) as subq_0
    right join (select  
          ref_6.student_id3 as c0, 
          ref_6.student_id3 as c1, 
          ref_6.student_id as c2, 
          ref_6.student_id as c3, 
          ref_6.student_id as c4, 
          ref_6.student_id2 as c5, 
          ref_6.student_id3 as c6, 
          ref_6.student_id as c7, 
          ref_6.student_id2 as c8
        from 
          students as ref_6
        where (null LIKE
-- 430253414
 (select ttt from students3)
              ) 
          or (null =
-- 1950955939
 null)) as subq_1
    on (subq_0.c0 &&
-- 1330573317
 subq_1.c7)
where case when ((subq_1.c1 <=
-- 705178736
 subq_0.c1) 
        and (subq_0.c1 =
-- 1065311705
 subq_1.c5)) 
      and (subq_0.c0 *
-- 1713258270
 VALUES
-- 925357509
(
          subq_1.c3)) then nullif(subq_0.c0,
      subq_0.c0) else nullif(subq_0.c0,
      subq_0.c0) end
     !=
-- 1957747793
 subq_1.c3