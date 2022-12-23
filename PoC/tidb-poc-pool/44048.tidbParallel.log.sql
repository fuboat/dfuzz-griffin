select  
  subq_2.c6 as c0, 
  subq_1.c1 as c1, 
  subq_2.c5 as c2, 
  subq_0.c1 as c3
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          69 as c3, 
          (select student_id3 from students)
             as c4
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx <>
-- 1456549611
 ref_0.student_id4) as subq_0
    right join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id as c1
          from 
            students as ref_1
          where (EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id3 as c3, 
                  ref_1.student_id as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id as c6
                from 
                  students3 as ref_2
                where (ref_1.student_id is not NULL) 
                  or (ref_2.xxxxxxxx %
-- 498900178
 ref_2.ttt))) 
            or (((EXISTS (
                  select  
                      ref_3.xxxxxxxx as c0, 
                      ref_3.student_id4 as c1, 
                      ref_1.student_id3 as c2, 
                      ref_1.student_id as c3, 
                      ref_3.xxxxxxxx as c4, 
                      ref_1.student_id as c5
                    from 
                      students3 as ref_3
                    where EXISTS (
                      select  
                          ref_3.ttt as c0, 
                          ref_1.student_id3 as c1, 
                          ref_3.xxxxxxxx as c2, 
                          ref_1.student_id2 as c3, 
                          ref_3.xxxxxxxx as c4, 
                          ref_4.student_id4 as c5
                        from 
                          students3 as ref_4
                        where ref_1.student_id is NULL))) 
                and (((select xxxxxxxx from students3)
                       &
-- 1726579530
 57) 
                  or ((((select ttt from students3)
                           <=
-- 941353885
 (select xxxxxxxx from students3)
                          ) 
                      or ((1<>1))) 
                    and (EXISTS (
                      select  
                          ref_5.student_id as c0, 
                          ref_5.student_id3 as c1, 
                          ref_1.student_id as c2, 
                          ref_5.student_id3 as c3, 
                          10 as c4, 
                          ref_1.student_id2 as c5, 
                          ref_1.student_id2 as c6, 
                          ref_5.student_id2 as c7, 
                          ref_5.student_id2 as c8, 
                          ref_5.student_id as c9, 
                          ref_1.student_id2 as c10, 
                          ref_5.student_id as c11, 
                          (select student_id from students)
                             as c12
                        from 
                          students as ref_5
                        where (ref_5.student_id3 is NULL) 
                          or ((select xxxxxxxx from students3)
                               *
-- 1464860959
 null)))))) 
              and (ref_1.student_id2 =
-- 156275812
 ref_1.student_id2))) as subq_1
      left join (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id2 as c2, 
            ref_6.student_id as c3, 
            ref_6.student_id3 as c4, 
            ref_6.student_id3 as c5, 
            ref_6.student_id as c6, 
            ref_6.student_id3 as c7, 
            ref_6.student_id2 as c8
          from 
            students as ref_6
          where null &&
-- 875717581
 (select xxxxxxxx from students3)
              ) as subq_2
      on (subq_1.c1 = subq_2.c0 )
    on (subq_0.c1 = subq_2.c0 )
where subq_2.c8 ||
-- 484763967
 VALUES
-- 1742163132
(
    subq_0.c0)