select  
  subq_0.c0 as c0, 
  subq_0.c3 as c1, 
  STR_TO_DATE
-- 327827090
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c2) as c2, 
  case when case when (1<>1) then null else null end
         |
-- 907904229
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c3
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_4.student_id3 as c1, 
        ref_3.xxxxxxxx as c2, 
        ref_5.xxxxxxxx as c3, 
        ref_4.student_id as c4, 
        ref_2.student_id as c5, 
        ref_0.student_id as c6, 
        ref_1.student_id as c7, 
        ref_8.student_id2 as c8
      from 
        students as ref_0
            right join students as ref_1
              inner join students as ref_2
              on (((null OR
-- 1350278188
 null) 
                    or (ref_1.student_id ||
-- 1386324819
 null)) 
                  and (((1=1)) 
                    and ((ref_1.student_id2 is not NULL) 
                      and (null *
-- 987223698
 ref_2.student_id3))))
            on (ref_0.student_id3 = ref_2.student_id )
          left join students3 as ref_3
              left join students as ref_4
              on (ref_3.student_id4 is NULL)
            inner join students3 as ref_5
              inner join students3 as ref_6
                right join students3 as ref_7
                  inner join students as ref_8
                  on (ref_7.student_id4 = ref_8.student_id )
                on (ref_6.xxxxxxxx = ref_7.xxxxxxxx )
              on (ref_8.student_id3 *
-- 750020301
 ref_7.student_id4)
            on (21 is not NULL)
          on ((11 is not NULL) 
              or (ref_5.xxxxxxxx %
-- 898102650
 ref_6.ttt))
      where coalesce(ref_1.student_id2,
          ref_1.student_id3) LIKE
-- 581174679
 ref_6.ttt) as subq_0
where case when nullif(coalesce(null,
          (select ttt from students3)
            ),
        (select ttt from students3)
          ) =
-- 1222694470
 case when ((null &&
-- 460040429
 null) 
            or (null LIKE
-- 2050175236
 null)) 
          or (subq_0.c2 =
-- 440007356
 subq_0.c4) then VALUES
-- 511047640
(
          subq_0.c6) else VALUES
-- 511047640
(
          subq_0.c6) end
         then JSON_EXTRACT
-- 694029396
(
      TIME
-- 308769723
(
        subq_0.c2),
      nullif(nullif(null,
          (select ttt from students3)
            ),
        null)) else JSON_EXTRACT
-- 694029396
(
      TIME
-- 308769723
(
        subq_0.c2),
      nullif(nullif(null,
          (select ttt from students3)
            ),
        null)) end
     ||
-- 1831785303
 (select ttt from students3)
    