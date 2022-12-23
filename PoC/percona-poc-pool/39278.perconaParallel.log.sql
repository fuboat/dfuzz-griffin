select  
  (select xxxxxxxx from students3)
     as c0
from 
  (select  
          ref_1.ttt as c0, 
          ref_2.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.ttt as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_2.ttt as c5, 
          ref_0.ttt as c6
        from 
          students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt = ref_1.ttt )
            right join students3 as ref_2
            on ((1=1))
        where (1=1)) as subq_0
    inner join (select  
          subq_1.c0 as c0, 
          case when (EXISTS (
                select  
                    ref_4.student_id as c0, 
                    subq_1.c0 as c1, 
                    subq_1.c0 as c2, 
                    ref_4.student_id2 as c3, 
                    (select student_id4 from students3)
                       as c4, 
                    subq_1.c0 as c5
                  from 
                    students as ref_4
                  where null LIKE
-- 784366927
 subq_1.c0)) 
              and (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    subq_1.c0 as c1
                  from 
                    students as ref_5
                  where ((3 is NULL) 
                      and (ref_5.student_id2 LIKE
-- 1496547862
 null)) 
                    and (null <
-- 1270761278
 ref_5.student_id))) then 96 else 96 end
             as c1, 
          1 as c2, 
          subq_1.c0 as c3, 
          subq_1.c0 as c4
        from 
          (select  
                (select student_id4 from students3)
                   as c0
              from 
                students3 as ref_3
              where ref_3.xxxxxxxx LIKE
-- 1034282151
 ref_3.ttt) as subq_1
        where ((EXISTS (
              select  
                  subq_1.c0 as c0, 
                  ref_6.student_id3 as c1, 
                  ref_6.student_id2 as c2, 
                  ref_6.student_id3 as c3, 
                  subq_1.c0 as c4, 
                  ref_6.student_id2 as c5, 
                  ref_6.student_id as c6, 
                  ref_6.student_id3 as c7, 
                  subq_1.c0 as c8, 
                  subq_1.c0 as c9, 
                  subq_1.c0 as c10, 
                  subq_1.c0 as c11, 
                  ref_6.student_id2 as c12, 
                  subq_1.c0 as c13, 
                  ref_6.student_id2 as c14, 
                  ref_6.student_id2 as c15, 
                  subq_1.c0 as c16, 
                  ref_6.student_id as c17, 
                  subq_1.c0 as c18, 
                  ref_6.student_id3 as c19, 
                  ref_6.student_id2 as c20
                from 
                  students as ref_6
                where (ref_6.student_id2 is NULL) 
                  and (subq_1.c0 <>
-- 593694298
 (select xxxxxxxx from students3)
                      ))) 
            or ((1<>1))) 
          and (subq_1.c0 is not NULL)) as subq_2
    on (subq_0.c1 <>
-- 1598002572
 subq_0.c4)
where (1=1)