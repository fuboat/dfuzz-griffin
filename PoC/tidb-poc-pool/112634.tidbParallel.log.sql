select  
  subq_0.c4 as c0, 
  ref_0.student_id3 as c1, 
  subq_0.c0 as c2, 
  49 as c3, 
  ref_0.student_id2 as c4, 
  subq_0.c2 as c5, 
  case when case when (select ttt from students3)
             MOD
-- 1900553541
 (select xxxxxxxx from students3)
             then subq_0.c1 else subq_0.c1 end
         &&
-- 2007905771
 ATAN
-- 1663080928
(
        (select xxxxxxxx from students3)
          ,
        case when subq_1.c0 &
-- 945117276
 (select ttt from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          ) then subq_1.c1 else subq_1.c1 end
     as c6, 
  subq_1.c1 as c7, 
  ref_0.student_id3 as c8, 
  subq_1.c1 as c9, 
  subq_1.c1 as c10, 
  subq_0.c2 as c11, 
  subq_0.c2 as c12
from 
  students as ref_0
      right join (select  
            ref_2.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_3.student_id as c2, 
            ref_1.student_id3 as c3, 
            ref_3.student_id as c4
          from 
            students as ref_1
              left join students as ref_2
                left join students as ref_3
                on ((1<>1))
              on (ref_1.student_id3 AND
-- 425245975
 ref_2.student_id3)
          where (select xxxxxxxx from students3)
               >
-- 882160379
 (select ttt from students3)
              ) as subq_0
      on ((null LIKE
-- 328298285
 (select ttt from students3)
              ) 
          and ((select student_id from students)
               is NULL))
    inner join (select  
          ref_4.student_id as c0, 
          19 as c1
        from 
          students as ref_4
        where ref_4.student_id3 is not NULL) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where case when null OR
-- 1877565100
 ref_0.student_id2 then nullif(coalesce((select ttt from students3)
          ,
        coalesce(null,
          (select ttt from students3)
            )),
      power
-- 1399689571
(
        null,
        subq_0.c4)) else nullif(coalesce((select ttt from students3)
          ,
        coalesce(null,
          (select ttt from students3)
            )),
      power
-- 1399689571
(
        null,
        subq_0.c4)) end
     !=
-- 1649760492
 VALUES
-- 571876647
(
    subq_0.c4)