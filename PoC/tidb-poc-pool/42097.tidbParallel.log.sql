select  
  subq_0.c4 as c0
from 
  (select  
          ref_2.ttt as c0, 
          ref_4.xxxxxxxx as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_4.student_id4 as c3, 
          case when (EXISTS (
                select  
                    37 as c0, 
                    ref_4.xxxxxxxx as c1, 
                    ref_3.student_id2 as c2, 
                    ref_1.student_id4 as c3, 
                    ref_4.ttt as c4, 
                    ref_3.student_id as c5, 
                    ref_0.ttt as c6
                  from 
                    students as ref_5
                  where ref_0.xxxxxxxx !=
-- 1801979802
 ref_4.xxxxxxxx)) 
              or (ref_2.student_id4 is NULL) then ref_3.student_id3 else ref_3.student_id3 end
             as c4, 
          ref_2.ttt as c5, 
          ref_1.ttt as c6, 
          (select student_id3 from students)
             as c7, 
          ref_4.student_id4 as c8
        from 
          students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id4 <=
-- 1402586708
 ref_1.student_id4)
            inner join students3 as ref_2
                inner join students as ref_3
                on ((6 is not NULL) 
                    and (ref_2.xxxxxxxx &&
-- 791698927
 ref_2.ttt))
              right join students3 as ref_4
              on (14 %
-- 2038664370
 (select student_id from students)
                    )
            on (((1=1)) 
                or (ref_3.student_id3 MOD
-- 1586903190
 ref_2.xxxxxxxx))
        where (1=1)) as subq_0
    left join (select  
          (select student_id4 from students3)
             as c0
        from 
          students3 as ref_6
            right join students as ref_7
              inner join students3 as ref_8
              on (ref_7.student_id2 is NULL)
            on (ref_6.student_id4 = ref_8.student_id4 )
        where ref_8.ttt MOD
-- 1407392292
 ref_8.ttt) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where (subq_0.c6 &&
-- 603570492
 case when case when subq_0.c0 LIKE
-- 669908538
 subq_0.c2 then subq_0.c4 else subq_0.c4 end
           <
-- 2027907669
 subq_0.c1 then subq_0.c3 else subq_0.c3 end
      ) 
  or (VALUES
-- 1675439379
(
      subq_0.c1) /
-- 2112255763
 subq_0.c3)