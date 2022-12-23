select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  nullif(subq_0.c0,
    subq_0.c0) as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_1.student_id4 as c0
      from 
        students as ref_0
              left join students3 as ref_1
              on ((ref_0.student_id is not NULL) 
                  and (((1<>1)) 
                    or (ref_1.ttt ||
-- 1511719909
 ref_1.ttt)))
            inner join students3 as ref_2
              left join students as ref_3
                right join students3 as ref_4
                on (ref_4.ttt MOD
-- 1339414910
 ref_4.ttt)
              on (null >
-- 1580468881
 ref_4.student_id4)
            on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
          inner join students as ref_5
          on ((1=1))
      where (((ref_2.xxxxxxxx ^
-- 450624808
 ref_4.xxxxxxxx) 
            or (ref_3.student_id2 ^
-- 2041555027
 ref_4.ttt)) 
          and ((((ref_5.student_id2 ||
-- 1537416479
 (select xxxxxxxx from students3)
                    ) 
                and (ref_0.student_id3 is NULL)) 
              and (ref_4.xxxxxxxx AND
-- 792063497
 ref_1.ttt)) 
            and (ref_4.xxxxxxxx MOD
-- 1731282077
 ref_4.xxxxxxxx))) 
        and (ref_2.ttt ^
-- 788682184
 ref_0.student_id2)) as subq_0
where case when subq_0.c0 *
-- 1570667748
 EXP
-- 712939805
(
        subq_0.c0) then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     =
-- 1911257971
 case when subq_0.c0 >=
-- 467378989
 VALUES
-- 1932773725
(
        subq_0.c0) then case when (select student_id from students)
           is not NULL then TRUNCATE
-- 1875646888
(
        subq_0.c0,
        subq_0.c0) else TRUNCATE
-- 1875646888
(
        subq_0.c0,
        subq_0.c0) end
       else case when (select student_id from students)
           is not NULL then TRUNCATE
-- 1875646888
(
        subq_0.c0,
        subq_0.c0) else TRUNCATE
-- 1875646888
(
        subq_0.c0,
        subq_0.c0) end
       end
    