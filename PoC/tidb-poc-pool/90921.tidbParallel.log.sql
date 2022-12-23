select  
  subq_0.c1 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  case when subq_0.c0 =
-- 130901632
 subq_0.c3 then 64 else 64 end
     as c2, 
  case when (((subq_0.c3 >=
-- 533484833
 subq_0.c2) 
          and (subq_0.c2 /
-- 2002144529
 subq_0.c3)) 
        or (subq_0.c2 AND
-- 661625290
 subq_0.c3)) 
      or (EXISTS (
        select  
            subq_0.c1 as c0, 
            ref_4.student_id3 as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id2 as c3, 
            subq_0.c4 as c4, 
            subq_0.c0 as c5
          from 
            students as ref_4
          where null OR
-- 1223650303
 subq_0.c2)) then subq_0.c0 else subq_0.c0 end
     as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c2 as c7, 
  subq_0.c4 as c8, 
  subq_0.c3 as c9, 
  subq_0.c3 as c10, 
  DATEDIFF
-- 493166697
(
    subq_0.c2,
    (select ttt from students3)
      ) as c11, 
  subq_0.c2 as c12
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_3.student_id2 as c1, 
        ref_2.xxxxxxxx as c2, 
        ref_1.student_id4 as c3, 
        nullif(ref_2.student_id4,
          ref_3.student_id3) as c4
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id = ref_1.student_id4 )
          right join students3 as ref_2
            inner join students as ref_3
            on (ref_2.xxxxxxxx %
-- 1526901068
 ref_2.xxxxxxxx)
          on (ref_2.student_id4 <>
-- 1221216242
 ref_1.xxxxxxxx)
      where ref_1.ttt is NULL) as subq_0
where case when OCT
-- 729588011
(
        subq_0.c3) %
-- 1970996743
 case when (1<>1) then VALUES
-- 323791664
(
          subq_0.c4) else VALUES
-- 323791664
(
          subq_0.c4) end
         then subq_0.c0 else subq_0.c0 end
     *
-- 1746719224
 null