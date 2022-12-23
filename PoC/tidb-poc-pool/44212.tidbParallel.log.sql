select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  60 as c2, 
  case when (((1=1)) 
        and ((subq_0.c2 ||
-- 1417241452
 subq_0.c1) 
          and (subq_0.c1 *
-- 1140551921
 subq_0.c0))) 
      and (subq_0.c2 is NULL) then subq_0.c0 else subq_0.c0 end
     as c3, 
  subq_0.c3 as c4, 
  TIMESTAMP
-- 1487074882
(
    subq_0.c1,
    case when (subq_0.c0 is not NULL) 
        and ((1=1)) then (select ttt from students3)
         else (select ttt from students3)
         end
      ) as c5
from 
  (select  
        ref_3.student_id2 as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_0.student_id as c2, 
        ref_0.student_id3 as c3
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id = ref_1.student_id4 )
          inner join students3 as ref_2
            inner join students as ref_3
            on (ref_2.student_id4 = ref_3.student_id )
          on (ref_0.student_id3 <
-- 751841726
 ref_2.xxxxxxxx)
      where (ref_3.student_id2 is NULL) 
        and (ref_1.student_id4 is NULL)) as subq_0
where (subq_0.c1 MOD
-- 657311291
 nullif(CHAR
-- 242595422
(
        (select student_id from students)
          ,
        upper
-- 1236945942
(
          subq_0.c3)),
      case when EXISTS (
          select  
              ref_4.student_id as c0, 
              ref_4.student_id2 as c1, 
              (select ttt from students3)
                 as c2, 
              ref_4.student_id2 as c3, 
              ref_4.student_id2 as c4, 
              subq_0.c2 as c5, 
              subq_0.c1 as c6, 
              subq_0.c2 as c7, 
              ref_4.student_id3 as c8, 
              subq_0.c0 as c9, 
              subq_0.c1 as c10, 
              ref_4.student_id as c11, 
              (select student_id2 from students)
                 as c12, 
              ref_4.student_id3 as c13, 
              ref_4.student_id2 as c14, 
              ref_4.student_id as c15, 
              subq_0.c1 as c16, 
              ref_4.student_id3 as c17, 
              subq_0.c3 as c18, 
              subq_0.c1 as c19
            from 
              students as ref_4
            where (select student_id4 from students3)
                 /
-- 2006794608
 (select ttt from students3)
                ) then null else null end
        )) 
  and (VALUES
-- 1941110138
(
      subq_0.c1) MOD
-- 1777318074
 subq_0.c0)