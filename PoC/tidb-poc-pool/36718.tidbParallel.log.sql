select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  CHAR
-- 600646106
(
    subq_0.c0,
    75) as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c3 as c6, 
  subq_0.c2 as c7, 
  subq_0.c4 as c8, 
  subq_0.c4 as c9, 
  case when ((((((1=1)) 
              or (subq_0.c0 /
-- 88380608
 subq_0.c4)) 
            or (((1<>1)) 
              and ((subq_0.c3 AND
-- 1714061190
 null) 
                and (subq_0.c2 !=
-- 729679855
 subq_0.c0)))) 
          and (subq_0.c0 is not NULL)) 
        or (subq_0.c0 is NULL)) 
      and (subq_0.c4 OR
-- 2841954
 subq_0.c4) then subq_0.c3 else subq_0.c3 end
     as c10, 
  78 as c11, 
  subq_0.c3 as c12, 
  subq_0.c4 as c13, 
  subq_0.c4 as c14, 
  subq_0.c3 as c15, 
  subq_0.c3 as c16, 
  nullif(subq_0.c0,
    (select ttt from students3)
      ) as c17, 
  subq_0.c2 as c18, 
  subq_0.c4 as c19, 
  nullif((select ttt from students3)
      ,
    subq_0.c2) as c20, 
  subq_0.c2 as c21, 
  subq_0.c3 as c22, 
  subq_0.c4 as c23, 
  FLOOR
-- 445267456
(
    subq_0.c3) as c24, 
  (select student_id4 from students3)
     as c25, 
  subq_0.c3 as c26, 
  subq_0.c2 as c27, 
  UUID_TO_BIN
-- 1745806234
(
    case when subq_0.c1 MOD
-- 355053539
 subq_0.c3 then subq_0.c0 else subq_0.c0 end
      ,
    coalesce(subq_0.c3,
      subq_0.c3)) as c28, 
  subq_0.c3 as c29, 
  subq_0.c4 as c30, 
  70 as c31, 
  POW
-- 1499213088
(
    subq_0.c1,
    subq_0.c2) as c32, 
  LOCATE
-- 1173974263
(
    subq_0.c1,
    subq_0.c0) as c33, 
  subq_0.c0 as c34, 
  subq_0.c1 as c35, 
  subq_0.c0 as c36, 
  (select student_id3 from students)
     as c37, 
  subq_0.c4 as c38
from 
  (select  
        ref_2.ttt as c0, 
        37 as c1, 
        ref_1.ttt as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_4.student_id as c4
      from 
        students as ref_0
              right join students3 as ref_1
              on (ref_1.xxxxxxxx LIKE
-- 1779037339
 ref_1.xxxxxxxx)
            left join students3 as ref_2
            on (null XOR
-- 2045156839
 ref_1.student_id4)
          right join students as ref_3
                inner join students as ref_4
                on (ref_4.student_id =
-- 778451002
 ref_4.student_id)
              right join students as ref_5
                left join students3 as ref_6
                on (ref_5.student_id3 ||
-- 1146948402
 ref_5.student_id3)
              on ((ref_3.student_id2 LIKE
-- 10873705
 ref_6.ttt) 
                  and (ref_5.student_id3 <
-- 794305052
 ref_3.student_id2))
            left join students3 as ref_7
            on (ref_7.xxxxxxxx is not NULL)
          on (ref_0.student_id3 = ref_5.student_id )
      where VALUES
-- 1764410257
(
          ref_6.ttt) ||
-- 1237906096
 nullif(ref_4.student_id2,
          coalesce(ref_1.student_id4,
            ref_0.student_id2))) as subq_0
where subq_0.c2 >=
-- 1874847582
 subq_0.c1