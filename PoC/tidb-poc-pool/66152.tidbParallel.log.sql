select  
  subq_1.c0 as c0
from 
  (select  
          ref_1.student_id as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id3 as c2, 
          ref_0.ttt as c3
        from 
          students3 as ref_0
            left join students as ref_1
            on ((ref_0.xxxxxxxx >
-- 1995038466
 ref_0.ttt) 
                and ((1<>1)))
        where (((1<>1)) 
            or ((ref_1.student_id is not NULL) 
              and (ref_1.student_id is NULL))) 
          or (EXISTS (
            select  
                ref_2.student_id4 as c0
              from 
                students3 as ref_2
              where ref_2.ttt MOD
-- 657311291
 ref_2.ttt))) as subq_0
    right join (select  
          ref_3.student_id2 as c0
        from 
          students as ref_3
              left join students as ref_4
              on (ref_3.student_id2 LIKE
-- 496969273
 (select student_id from students)
                    )
            inner join students as ref_5
            on (ref_4.student_id3 = ref_5.student_id )
        where null &
-- 1908636548
 coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              )) as subq_1
    on ((subq_0.c2 *
-- 948093345
 subq_0.c3) 
        and (subq_0.c3 OR
-- 1671124114
 subq_0.c3))
where ((1=1)) 
  and (subq_0.c3 >=
-- 1021995857
 VALUES
-- 1235137619
(
      subq_0.c1))