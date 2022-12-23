select  
  subq_1.c3 as c0, 
  subq_0.c2 as c1
from 
  (select  
          ref_1.student_id as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_3.student_id as c2
        from 
          students3 as ref_0
              inner join students as ref_1
              on ((((1=1)) 
                    and (ref_0.student_id4 is not NULL)) 
                  and (ref_0.xxxxxxxx is NULL))
            left join students as ref_2
              inner join students as ref_3
              on (EXISTS (
                  select  
                      ref_2.student_id3 as c0, 
                      ref_4.student_id4 as c1, 
                      ref_2.student_id2 as c2, 
                      ref_4.student_id4 as c3, 
                      ref_3.student_id3 as c4
                    from 
                      students3 as ref_4
                    where (1<>1)))
            on (ref_1.student_id = ref_2.student_id )
        where (1=1)) as subq_0
    right join (select  
          ref_5.student_id as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id as c2, 
          ref_5.student_id3 as c3
        from 
          students as ref_5
        where ref_5.student_id2 >=
-- 523169411
 case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as subq_1
    on ((1<>1))
where VALUES
-- 1439948810
(
    subq_0.c0) *
-- 1787063274
 subq_0.c1