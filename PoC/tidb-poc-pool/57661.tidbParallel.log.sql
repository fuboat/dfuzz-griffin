select  
  subq_0.c0 as c0, 
  subq_1.c5 as c1, 
  subq_0.c0 as c2
from 
  (select  
          ref_1.xxxxxxxx as c0
        from 
          students as ref_0
            inner join students3 as ref_1
            on ((ref_1.xxxxxxxx <=
-- 1880889181
 null) 
                or (ref_1.xxxxxxxx <>
-- 44344048
 ref_1.student_id4))
        where (ref_0.student_id3 is NULL) 
          or ((select student_id3 from students)
               is not NULL)) as subq_0
    left join (select  
          ref_2.student_id3 as c0, 
          ref_2.student_id3 as c1, 
          78 as c2, 
          ref_2.student_id3 as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id3 as c5, 
          ref_2.student_id as c6, 
          ref_2.student_id2 as c7, 
          ref_2.student_id as c8, 
          ref_2.student_id as c9, 
          ref_2.student_id2 as c10, 
          (select student_id3 from students)
             as c11
        from 
          students as ref_2
        where (select ttt from students3)
             <>
-- 592722882
 ref_2.student_id3) as subq_1
    on (((1=1)) 
        and ((select student_id2 from students)
             is not NULL))
where case when ((subq_1.c2 &&
-- 1789413158
 null) 
        or ((((1=1)) 
            or ((select xxxxxxxx from students3)
                 /
-- 2138692985
 (select xxxxxxxx from students3)
                )) 
          or (subq_0.c0 is NULL))) 
      and (subq_0.c0 <
-- 2038862014
 nullif(null,
          null)) then subq_1.c5 else subq_1.c5 end
     XOR
-- 827357954
 atan
-- 1121435866
(
    (select student_id4 from students3)
      ,
    coalesce(nullif(case when subq_0.c0 is not NULL then null else null end
          ,
        (select ttt from students3)
          ),
      case when (null XOR
-- 947253929
 null) 
          or (((select ttt from students3)
                 &&
-- 963771287
 subq_0.c0) 
            and ((select student_id3 from students)
                 is not NULL)) then VALUES
-- 1231941367
(
          subq_0.c0) else VALUES
-- 1231941367
(
          subq_0.c0) end
        ))