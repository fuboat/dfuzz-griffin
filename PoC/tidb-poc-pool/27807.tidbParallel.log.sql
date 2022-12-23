select  
  24 as c0, 
  subq_1.c0 as c1, 
  subq_1.c1 as c2, 
  subq_0.c7 as c3, 
  subq_0.c3 as c4
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id3 as c6, 
          ref_1.student_id as c7, 
          ref_1.student_id2 as c8, 
          ref_1.student_id3 as c9, 
          ref_0.student_id as c10, 
          ref_1.student_id3 as c11, 
          ref_0.student_id as c12
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
        where ((ref_1.student_id3 <>
-- 1727638891
 ref_1.student_id2) 
            or ((ref_0.student_id3 <>
-- 1727638891
 (select student_id from students)
                  ) 
              and ((select ttt from students3)
                   <
-- 524322535
 ref_0.student_id2))) 
          or ((EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id3 as c5, 
                  ref_1.student_id3 as c6, 
                  ref_1.student_id as c7, 
                  (select ttt from students3)
                     as c8, 
                  ref_1.student_id as c9
                from 
                  students3 as ref_2
                where ref_2.xxxxxxxx &&
-- 46378435
 ref_1.student_id)) 
            or (ref_1.student_id %
-- 182592662
 null))) as subq_0
    right join (select  
          ref_4.student_id3 as c0, 
          case when null <
-- 524322535
 ref_4.student_id2 then ref_3.student_id else ref_3.student_id end
             as c1, 
          ref_3.student_id2 as c2
        from 
          students as ref_3
            left join students as ref_4
            on (ref_4.student_id3 MOD
-- 124715305
 (select ttt from students3)
                  )
        where ref_3.student_id AND
-- 1423310283
 null) as subq_1
    on (null &&
-- 1805663368
 case when ((subq_0.c11 is NULL) 
              or (subq_1.c2 is not NULL)) 
            and ((1<>1)) then case when subq_1.c0 is NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when subq_1.c0 is NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          )
where coalesce((select ttt from students3)
      ,
    case when subq_0.c11 ||
-- 1505533181
 VALUES
-- 914498134
(
          subq_0.c12) then null else null end
      ) AND
-- 437537334
 subq_1.c2