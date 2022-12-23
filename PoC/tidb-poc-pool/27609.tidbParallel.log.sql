select  
  subq_1.c1 as c0, 
  subq_1.c1 as c1
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_3.student_id4 as c1, 
        ref_1.student_id2 as c2
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id3 as c2
              from 
                students as ref_0
              where (1=1)) as subq_0
          inner join students as ref_1
              right join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            left join students3 as ref_3
              right join students3 as ref_4
              on ((1=1))
            on (null &&
-- 1166024100
 ref_4.xxxxxxxx)
          on ((ref_1.student_id is NULL) 
              or ((ref_3.ttt &&
-- 2112528260
 ref_4.ttt) 
                or (ref_1.student_id2 =
-- 888906197
 ref_4.ttt)))
      where ADDDATE
-- 1761553239
(
          ref_4.xxxxxxxx,
          ref_4.xxxxxxxx) *
-- 674087531
 ref_4.ttt) as subq_1
where (((((EXISTS (
            select  
                ref_5.student_id3 as c0, 
                ref_5.student_id as c1, 
                ref_5.student_id3 as c2, 
                subq_1.c1 as c3, 
                subq_1.c0 as c4
              from 
                students as ref_5
              where null AND
-- 1953044687
 ref_5.student_id2)) 
          or ((subq_1.c0 <
-- 1749024605
 null) 
            and ((select ttt from students3)
                 <=
-- 1485039129
 (select student_id4 from students3)
                ))) 
        or (LEAST
-- 731893930
(
            subq_1.c0,
            (select ttt from students3)
              ) >
-- 1887097654
 VALUES
-- 1830354908
(
            subq_1.c1))) 
      and (((EXISTS (
            select  
                subq_1.c1 as c0, 
                ref_6.xxxxxxxx as c1, 
                subq_1.c0 as c2, 
                ref_6.ttt as c3, 
                subq_1.c2 as c4, 
                ref_6.ttt as c5, 
                subq_1.c0 as c6, 
                ref_6.student_id4 as c7
              from 
                students3 as ref_6
              where ref_6.ttt ||
-- 1346293807
 ref_6.xxxxxxxx)) 
          or (subq_1.c2 is NULL)) 
        and (subq_1.c1 OR
-- 322232273
 (select student_id from students)
            ))) 
    or (subq_1.c0 !=
-- 469283917
 DAYOFMONTH
-- 2078486221
(
        subq_1.c2))) 
  and (subq_1.c2 <
-- 125499895
 7)