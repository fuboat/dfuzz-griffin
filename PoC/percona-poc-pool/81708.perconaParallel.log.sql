select  
  subq_1.c0 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        subq_0.c3 as c2, 
        case when EXISTS (
            select  
                ref_4.xxxxxxxx as c0
              from 
                students3 as ref_4
                  inner join students3 as ref_5
                  on (ref_4.ttt = ref_5.ttt )
              where subq_0.c3 is NULL) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c3
      from 
        (select  
              ref_1.student_id as c0, 
              ref_1.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              (select student_id4 from students3)
                 as c3, 
              ref_1.student_id as c4
            from 
              students as ref_0
                left join students as ref_1
                on ((null <
-- 45765684
 (select ttt from students3)
                        ) 
                    or (ref_1.student_id2 is not NULL))
            where ((EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      (select student_id2 from students)
                         as c1, 
                      ref_2.student_id as c2, 
                      ref_1.student_id as c3
                    from 
                      students as ref_2
                    where (((1<>1)) 
                        or (ref_0.student_id2 is NULL)) 
                      and ((ref_0.student_id2 /
-- 1621590919
 null) 
                        and ((1=1))))) 
                and (null MOD
-- 1777838909
 null)) 
              or (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    7 as c1, 
                    ref_3.student_id4 as c2, 
                    ref_1.student_id as c3, 
                    ref_3.student_id4 as c4, 
                    ref_1.student_id3 as c5, 
                    ref_0.student_id3 as c6, 
                    ref_0.student_id3 as c7, 
                    (select student_id2 from students)
                       as c8, 
                    ref_0.student_id3 as c9
                  from 
                    students3 as ref_3
                  where (select ttt from students3)
                       AND
-- 1287327173
 ref_3.xxxxxxxx))) as subq_0
      where ((1=1)) 
        or (subq_0.c1 is NULL)) as subq_1
where subq_1.c2 *
-- 1373597034
 case when (select ttt from students3)
         ^
-- 1046440668
 (select ttt from students3)
         then nullif(subq_1.c0,
      subq_1.c0) else nullif(subq_1.c0,
      subq_1.c0) end
    