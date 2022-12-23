select  
  (select student_id4 from students3)
     as c0
from 
  (select  
            ref_0.student_id4 as c0
          from 
            students3 as ref_0
          where (ref_0.ttt <=
-- 177459948
 ref_0.student_id4) 
            or (ref_0.ttt &
-- 1950622654
 ref_0.xxxxxxxx)) as subq_0
      left join (select  
              ref_1.ttt as c0
            from 
              students3 as ref_1
                inner join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
            where ref_1.ttt <
-- 1673155181
 ref_1.ttt) as subq_1
        left join (select  
              ref_4.student_id4 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id2 as c2
            from 
              students as ref_3
                inner join students3 as ref_4
                on ((ref_4.xxxxxxxx &&
-- 674087531
 ref_3.student_id) 
                    and (ref_4.xxxxxxxx ||
-- 1910141133
 ref_4.xxxxxxxx))
            where (ref_3.student_id is not NULL) 
              or (EXISTS (
                select  
                    ref_4.ttt as c0, 
                    ref_5.student_id as c1, 
                    ref_4.ttt as c2
                  from 
                    students as ref_5
                  where ref_5.student_id &
-- 201412843
 ref_4.ttt))) as subq_2
        on (subq_2.c1 is NULL)
      on (subq_0.c0 = subq_2.c0 )
    inner join (select  
          ref_6.student_id3 as c0, 
          (select student_id from students)
             as c1, 
          ref_6.student_id2 as c2, 
          ref_6.student_id as c3
        from 
          students as ref_6
        where ((ref_6.student_id2 <=
-- 847110094
 null) 
            and ((select xxxxxxxx from students3)
                 MOD
-- 1430304607
 null)) 
          or ((select ttt from students3)
               ||
-- 266510489
 (select ttt from students3)
              )) as subq_3
    on (((select student_id4 from students3)
             is not NULL) 
        or ((1=1)))
where power
-- 219594302
(
    subq_1.c0,
    null) MOD
-- 2082360401
 VALUES
-- 336472033
(
    subq_1.c0)