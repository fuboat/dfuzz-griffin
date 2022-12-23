select  
  subq_1.c0 as c0, 
  (select student_id3 from students)
     as c1
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        20 as c3, 
        subq_0.c0 as c4, 
        case when EXISTS (
            select  
                ref_3.student_id3 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                subq_0.c0 as c3
              from 
                students as ref_3
              where (((EXISTS (
                      select  
                          ref_4.student_id2 as c0, 
                          ref_4.student_id3 as c1, 
                          subq_0.c0 as c2, 
                          subq_0.c0 as c3
                        from 
                          students as ref_4
                        where ref_4.student_id2 AND
-- 303848381
 ref_3.student_id2)) 
                    and (((select xxxxxxxx from students3)
                           &&
-- 914176848
 null) 
                      and ((1<>1)))) 
                  or (ref_3.student_id2 &
-- 834480385
 null)) 
                or (ref_3.student_id2 &&
-- 2013380722
 ref_3.student_id)) then 64 else 64 end
           as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        coalesce((select student_id2 from students)
            ,
          subq_0.c0) as c12, 
        subq_0.c0 as c13
      from 
        (select  
              (select student_id2 from students)
                 as c0
            from 
              students3 as ref_0
                  inner join students as ref_1
                  on (ref_0.student_id4 = ref_1.student_id )
                inner join students3 as ref_2
                on (ref_0.ttt OR
-- 420253647
 ref_0.xxxxxxxx)
            where ((ref_2.xxxxxxxx >
-- 206805558
 ref_1.student_id2) 
                or ((select xxxxxxxx from students3)
                     OR
-- 1438730474
 ref_0.xxxxxxxx)) 
              or (ref_1.student_id ^
-- 1431651872
 ref_2.xxxxxxxx)) as subq_0
      where ST_GeometryFromText
-- 427814750
(
          case when (select ttt from students3)
                 >=
-- 734942923
 subq_0.c0 then null else null end
            ,
          subq_0.c0) LIKE
-- 827357954
 null) as subq_1
where subq_1.c0 |
-- 1563321070
 case when case when ((select xxxxxxxx from students3)
               &&
-- 914176848
 null) 
          or (subq_1.c4 is not NULL) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         &&
-- 914176848
 (select ttt from students3)
         then (select ttt from students3)
       else (select ttt from students3)
       end
    