select  
  greatest
-- 1265426865
(
    case when subq_0.c4 is not NULL then subq_0.c3 else subq_0.c3 end
      ,
    CHAR
-- 14933990
(
      coalesce(abs
-- 25109644
(
          subq_0.c7),
        TIMEDIFF
-- 1644210801
(
          subq_0.c8,
          (select ttt from students3)
            )),
      subq_0.c10)) as c0, 
  RAND
-- 2146220943
(
    subq_0.c9) as c1, 
  subq_0.c2 as c2, 
  subq_0.c7 as c3, 
  subq_0.c2 as c4
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id4 as c2, 
        (select student_id2 from students)
           as c3, 
        ref_1.student_id as c4, 
        ref_0.student_id4 as c5, 
        ref_2.xxxxxxxx as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_2.xxxxxxxx as c8, 
        JSON_LENGTH
-- 1786910435
(
          ref_1.student_id2) as c9, 
        ref_0.xxxxxxxx as c10
      from 
        students3 as ref_0
          inner join students as ref_1
            right join students3 as ref_2
            on ((1=1))
          on (ref_0.ttt = ref_2.ttt )
      where ref_0.ttt <>
-- 620145550
 ref_2.xxxxxxxx) as subq_0
where case when nullif(nullif(atan
-- 824215546
(
            (select ttt from students3)
              ,
            subq_0.c10),
          left
-- 2021912843
(
            subq_0.c10,
            subq_0.c10)),
        (select ttt from students3)
          ) <
-- 352118606
 subq_0.c4 then nullif(null,
      JSON_ARRAY
-- 1595747036
(
        (select ttt from students3)
          ,
        subq_0.c0)) else nullif(null,
      JSON_ARRAY
-- 1595747036
(
        (select ttt from students3)
          ,
        subq_0.c0)) end
     ||
-- 786039021
 VALUES
-- 686714201
(
    subq_0.c3)